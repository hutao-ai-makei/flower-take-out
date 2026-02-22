package com.sky.utils;

import com.aliyun.oss.ClientException;
import com.aliyun.oss.OSS;
import com.aliyun.oss.OSSClientBuilder;
import com.aliyun.oss.OSSException;
import lombok.AllArgsConstructor;
import lombok.Data;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import java.io.ByteArrayInputStream;

@Data
@AllArgsConstructor
public class AliOssUtil {

    /**
     * 【方案一关键点】
     * 手动声明 Logger，不再依赖 Lombok 的 @Slf4j
     */
    private static final Logger log =
            LoggerFactory.getLogger(AliOssUtil.class);

    private String endpoint;
    private String accessKeyId;
    private String accessKeySecret;
    private String bucketName;

    /**
     * 文件上传
     *
     * @param bytes      文件字节数组
     * @param objectName OSS 中的对象名
     * @return 文件访问 URL
     */
    public String upload(byte[] bytes, String objectName) {

        // 创建 OSSClient 实例
        OSS ossClient = new OSSClientBuilder()
                .build(endpoint, accessKeyId, accessKeySecret);

        try {
            // 创建 PutObject 请求
            ossClient.putObject(
                    bucketName,
                    objectName,
                    new ByteArrayInputStream(bytes)
            );
        } catch (OSSException oe) {
            log.error("OSS 服务端异常，文件上传失败", oe);
        } catch (ClientException ce) {
            log.error("OSS 客户端异常，可能是网络问题", ce);
        } finally {
            if (ossClient != null) {
                ossClient.shutdown();
            }
        }

        // 文件访问路径规则：https://BucketName.Endpoint/ObjectName
        String fileUrl = "https://" +
                bucketName + "." +
                endpoint + "/" +
                objectName;

        log.info("文件上传成功，访问地址：{}", fileUrl);

        return fileUrl;
    }
}
