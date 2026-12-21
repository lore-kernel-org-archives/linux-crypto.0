Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854818;
	b=nYopprdvyB3kwu8tEoS4M+IEGjZAs5poKlpTATzpd2RgUK8VcdntMbf3DEt8Zg0nLz6f
	 Ldm+AeRoCcxeSOUTLam4G2UQQEtOgkZKPgBwCw0hMs8BpZPMdMpWSusxri3kBs/tGtX9M
	 Jv+TBdRGHqL02hpZj0TG6ht/if2AmrY6ebgEE758k69gmHdmaVYYWKi9hqoIUwacZnuhM
	 H549PkPFQSpAUXBsgxkmTtHX8udcJ522eomME9BC86i8HjFrnz1buYo0LfECAFFmpl6lP
	 oGv+FFePRWyBmbgO3QXmEnElNCbp0sIkJoyv1cB4q0Vpq79lMa+pGrMOdjl6xj+OAUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854818;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=F+DCESetfo4alXEEWOPEVLdfwS5kmpzNnZI5T5uoXck=;
	b=mRZlV/Lpjplpb2fTbSz+Xwz3i1e5XLhR8yykgNGKr1vnw8z+tK3gDq3sElRc84YywQS7
	 MSzo4XUVYlwDy+uB8IUoQXlepMEdSilv0DZQDPWeuGBHpzXWAvV49Z2+MJM3emYWEVTeC
	 hXQ8GR/fvkRWrHed3HdoIb+FL+BGM4vw1AK3sOwYeCEY/MdP+L9iL9SXWAcvFcuDdtQPk
	 uSMHQUVNJ+9BsQ2jWdajZ8w/FLnHnjxe/DW+2/4jPt0/zpI5k0FCqvYF1hhRo1oTz67Ie
	 6lsdJwSMnRrzTGcWGEY3xior0mrLtPU2qIcY+d+0YR3jRbxPkYDcN5XeTITcmCFmcVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JNzCS4x2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Rm/BLyin";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A925606A335
	for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 12:06:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A925606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JNzCS4x2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rm/BLyin
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBUssc344881
	for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 12:06:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	F+DCESetfo4alXEEWOPEVLdfwS5kmpzNnZI5T5uoXck=; b=JNzCS4x2DqikrGYk
	QMQW2EKKgvsMIWEQ/RGj5MHdYfcYEmr384Eu3RXBLBVxYTHy0V9u6f90OnQCSvNa
	+eBuID0Sbmhq+DaycrF632VpOG7dXXfwgzK5D9hLLw0cSyQL49dq8VT1p8BalWl2
	eCdmawTFmrqpzy1NbJ7+2UDUoC/6MtTPsbZu4CoI6fHJhMRZvbFMR90Th+Pt79/l
	cXHnop1H72jbmaI4KkeVPncFNnmP6SmU+19tcEUk0IjcNQzeHoYtnNgc7qFM/Cjn
	Eltkgsj/KKvQebKLqMpLW9aNMEFiu0ICftnpwcOsYcybpu2sc+vdimmSEdII7nub
	UONZqA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq2nu0892-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 12:06:56 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f7622d0c71so511635ad.2
        for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 04:06:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797854816; x=1798459616; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F+DCESetfo4alXEEWOPEVLdfwS5kmpzNnZI5T5uoXck=;
        b=Rm/BLyintJ60Bo/kftuo1Q8pnsfAy99iaaOLjUJwZn8ZxizzBzkbhbp3eSw/zOcJMj
         ovgDE7D5M7rWicNoqMyM7GlOEqi0Vxe4180e/TaofXh/PYYa3+W8U3n4GniPRJV4CGZc
         2GbRmItrNYoHZdcgvYWWQ4rJPCpT9diCbFGqXHt9CURsGSTqsPx9BhbNdXa3g9rEh22o
         enNhEmWHTSMdfWUcTBkTuNxld0Xiqi7lrjtqZW7CcCVGRGyaB6lkyOZBUlnAGh2ypU75
         tRmU6rzNEW/Y4M9eesRmLeaF3pFHP4KttiUl9uKZPaVOWzT73MeFfd/qqU6JuH+2p8mD
         rjFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854816; x=1798459616;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F+DCESetfo4alXEEWOPEVLdfwS5kmpzNnZI5T5uoXck=;
        b=dMkPDr9aI11z7LWbDFxIwrUmnM4VmI7Z/OOLMoo+QptSUsb+04drog6DRhw4zoq/1k
         M41RycJOP0bOdkwf33+jUn81YUINiAPEUWQTruLg9kiFkgeZVmE56crv1ychRUhdbi2W
         mv9lBdpopauNxWxoxslq9GfEzJC2zEjJpztvUP7Lx8JMJ3mcH1+r2qxop+m8xkKkdZ6y
         nDPGXH/QjwUX3tyErzoLzwEu0CIMZZQ68bgWD2bQPqjQFk1t9yHxnAOndPAonmdzh7Eb
         OADSM5Ras6eLYMvixPXihfFgsUKZ0OiDqscX36dAuXdl1Mz27cIx9EOReCEKQ558vBuV
         DJxQ==
X-Forwarded-Encrypted: i=1; AL+hErEcLwB0v1NfAg7lNkaLqvTm2KjXlLST81XuZIguKb3JvfblxHr0KsPw7gYsyyO99Xr9qOh3FFAvrok4Gvw=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/tz85S+FJWXnY6waZ1q1t1FUk8Ze/tG2jINvIzS2hPi4sSnLa
	Epwri2peNq8r0Jbt4fLkFHRAx2yOrCWGgwHO/pvL1+QgLeoQQ3Da/TZNNvfRfogvIPqfJH8xaVq
	v0JYQyARFvJa7hrxhqWRcmptUmw2JnMSUTm2pZm2EMCnzJ4ZVJLhMf0oT+Et53TuCckk=
X-Gm-Gg: AZFdTZcQ8PQGwd8cJ4LKLLmi/nMjOIIliSvsfM8UCns1w7NG7iGgZtaXztjBfVUBf9j
	5iijYnZYCaXflvwzOw8ZBy0JVnkhjughq4tfg4aSpKkFveV+l9rw6ecNV6GTLIW5jwBG9OkxMkq
	7QLIKzdhWT2OpQvj2E0MkCRpLpOfrb/6izxCbzdkk0zgrQwyRBObCfSOY3Vu8P30cOtBsUcDqW5
	qJFmEt7m2l5reQ3flK5S4uV6Q8DnPwrPLKt2C7qL0AgmDXc+ZD9hMD+YPgFXPTcDEpkDW9YBv7s
	lcvX1OSsdj9Y9gXxyrwKrJVdbS7P08SDLsAFmisCD6FqkyU33HtPhzZLNPx43UAsmfXCIVGHzzG
	SkCE4sKs6SKcpu6yeeftr1gR+C9Ak36E4rPIW1zlElY1dEGKo7oKLiC0ivd/JpdCrr+RVgz17uJ
	D+Ok/9Jt6QRW9MPje824JQchnDk6aZ30op6+i5Q/wGxhrIOBumnUsNJUj5
X-Received: by 2002:a17:903:37cd:b0:2f7:12e6:2dd5 with SMTP id d9443c01a7336-2f712e63074mr39796055ad.44.1797854815832;
        Mon, 21 Dec 2026 04:06:55 -0800 (PST)
X-Received: by 2002:a17:903:37cd:b0:2f7:12e6:2dd5 with SMTP id d9443c01a7336-2f712e63074mr39795725ad.44.1797854815259;
        Mon, 21 Dec 2026 04:06:55 -0800 (PST)
Received: from cse-cd04-lnx.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52a056sm44711935ad.69.2026.12.21.04.06.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 04:06:54 -0800 (PST)
From: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 20:06:26 +0800
Subject: [PATCH v4 1/9] crypto: qce: Limit QCE 6.0.0 BAM FIFOs to 4 KiB
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-codex-qce-dma-bounds-upstream-20261201-v4-1-86b03b18ed33@oss.qualcomm.com>
References: <20261221-codex-qce-dma-bounds-upstream-20261201-v4-0-86b03b18ed33@oss.qualcomm.com>
In-Reply-To: <20261221-codex-qce-dma-bounds-upstream-20261201-v4-0-86b03b18ed33@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
        Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>, Vinod Koul <vkoul@kernel.org>,
        Frank Li <Frank.Li@kernel.org>, Frank Li <Frank.li@oss.nxp.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Thara Gopinath <thara.gopinath@linaro.org>,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        linux-crypto@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        dmaengine@vger.kernel.org,
        Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797854805; l=12641;
 i=wenjia.zhang@oss.qualcomm.com; s=20250717; h=from:subject:message-id;
 bh=vJbv7ybe52uq7Rmia3tyBE6pzLkNULqw1/+W5FgTiTs=;
 b=EwreWXRUjn4tMeDLBlqSNNRzrk0ygIuqGmZ0oKgAYuLTN9lfx0MqoLn8P+l2bi1voSZiZooRS
 ijvvMQ7edjKCeURNijPZgVjzqjJal7TKGUBdAqUgzB6kusAD4NF2Z/h
X-Developer-Key: i=wenjia.zhang@oss.qualcomm.com; a=ed25519;
 pk=Of53/+6KgVgPh1R/xUMTbXVCnBiHTmHby8ySh2ShLtw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMCBTYWx0ZWRfX5VP4G0xJv+ca
 H+kDnZYsjzojtosS/eVartLhF+zvlP0V1b4NNKayuQbqIBthU5SE1YfMwBu7pR9U9ZhwvFhNUNo
 DHYAggEg4gGZc9D1lTaUOJbK+d3Rzfe21VitmWchV3urXQLYw6VJrEP8/GTqKErhXjNpqdNK3Jj
 gGWy28qJ9MnKNNSs8o944A6ih7Vax/F5A591cspTNOWqXv6ZKFiB0xRAc8NURNet3hlF/HZy4g1
 NVeIdFSClU8RFjw9gM22/IEe9OX62iq1gq0BjKOReu5+sGNZeZMUjg/CycYQCut3MEuECW7Rn/q
 gE7m47gsoEk7BktT6t6x5MJupum+nDC+rM7IlEjnBdf1gtmW3PdASADSqEjmpMAbKLdk91BeELx
 aPpJVnvrVCEtqYR9qbg+Z9kV7hHYRtGhEdPIzKYMtSY9AhG4z7JsyhLDEnW6aT7+sf1Uo8/0FBz
 OzaVkyD+WrK8oAb3axw==
X-Proofpoint-ORIG-GUID: M-DXIaOopZYTNpGVP3b02hH1FjYsAc6w
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMCBTYWx0ZWRfX3bIH/vsXYP0g
 Gq3wKZyoK5TbLiCDgWilkQmJ5m2WxQ9MQz+jqh+Rnc2buttY5broHZO6A773Q2Fp8sPZLxwfnKv
 vULPc3OK38xNkfxQVFJkGed9RMaU++o=
X-Authority-Analysis: v=2.4 cv=XaccX455 c=1 sm=1 tr=0 ts=6b291660 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=-K15aID623KlWimxWTsA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: M-DXIaOopZYTNpGVP3b02hH1FjYsAc6w
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 spamscore=0 phishscore=0 suspectscore=0
 malwarescore=0 lowpriorityscore=0 bulkscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210030

QCE 6.0.0 requires 4 KiB descriptor FIFOs. Using the default BAM FIFO
size on this version can cause an SMMU fault and leave crypto selftests
waiting for DMA completion.

Allow the client to choose the FIFO size before pipe initialization,
and use that size for ring offsets and descriptor accounting. Generate
an intermediate interrupt when a sized ring cannot queue the complete
transaction, so the remaining descriptors can be submitted.

Read the powered QCE version and request 4 KiB for 6.0.0. Leave the
default unchanged for other versions, including 6.0.1.

Signed-off-by: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>

---
Changes in v4:
- Rewrite the description around the hardware constraint and failure.
Changes in v3:
- Select QCE 6.0.0 from powered IP version detection instead of socinfo.
---
 drivers/crypto/qce/core.c        |  8 +++++
 drivers/crypto/qce/dma.c         | 28 +++++++++++++--
 drivers/crypto/qce/dma.h         |  1 +
 drivers/dma/qcom/bam_dma.c       | 77 +++++++++++++++++++++++++++++++---------
 include/linux/dma/qcom_bam_dma.h | 12 +++++++
 5 files changed, 107 insertions(+), 19 deletions(-)

diff --git a/drivers/crypto/qce/core.c b/drivers/crypto/qce/core.c
index 5f17974be28f689ff5e779fb0bdc87ba1c910859..cff96487a372cda594105394480a4c9f6ca4a71f 100644
--- a/drivers/crypto/qce/core.c
+++ b/drivers/crypto/qce/core.c
@@ -170,6 +170,7 @@ static void qce_async_request_done(struct qce_device *qce, int ret)
 static int qce_check_version(struct qce_device *qce)
 {
 	u32 major, minor, step;
+	int ret;
 
 	qce_get_version(qce, &major, &minor, &step);
 
@@ -180,6 +181,13 @@ static int qce_check_version(struct qce_device *qce)
 	if (major == 5 && minor == 0)
 		return -ENODEV;
 
+	/* QCE 6.0.0 requires 4 KiB descriptor FIFOs; 6.0.1 fixes this. */
+	if (major == 6 && minor == 0 && step == 0) {
+		ret = qce_dma_configure_fifo(qce->dev, &qce->dma);
+		if (ret)
+			return ret;
+	}
+
 	qce->burst_size = QCE_BAM_BURST_SIZE;
 
 	/*
diff --git a/drivers/crypto/qce/dma.c b/drivers/crypto/qce/dma.c
index 0df06e2903f06f8b966fa58befb26efd5bc50a68..90051d4b72016526e130e9fd168dbfb91924b862 100644
--- a/drivers/crypto/qce/dma.c
+++ b/drivers/crypto/qce/dma.c
@@ -5,10 +5,34 @@
 
 #include <linux/device.h>
 #include <linux/dmaengine.h>
+#include <linux/dma/qcom_bam_dma.h>
+#include <linux/sizes.h>
 #include <crypto/scatterwalk.h>
 
 #include "dma.h"
 
+int qce_dma_configure_fifo(struct device *dev, struct qce_dma_data *dma)
+{
+	struct bam_fifo_config fifo = { .desc_fifo_size = SZ_4K };
+	struct dma_slave_config cfg = {
+		.direction = DMA_MEM_TO_DEV,
+		.peripheral_config = &fifo,
+		.peripheral_size = sizeof(fifo),
+	};
+	int ret;
+
+	ret = dmaengine_slave_config(dma->rxchan, &cfg);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to configure RX FIFO\n");
+	cfg.direction = DMA_DEV_TO_MEM;
+	ret = dmaengine_slave_config(dma->txchan, &cfg);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to configure TX FIFO\n");
+
+	dev_dbg(dev, "QCE BAM descriptor FIFOs: 4096 bytes per pipe\n");
+	return 0;
+}
+
 static void qce_dma_release(void *data)
 {
 	struct qce_dma_data *dma = data;
@@ -38,14 +62,14 @@ int devm_qce_dma_request(struct device *dev, struct qce_dma_data *dma)
 				  GFP_KERNEL);
 	if (!dma->result_buf) {
 		ret = -ENOMEM;
-		goto error_nomem;
+		goto error_release_rx;
 	}
 
 	dma->ignore_buf = dma->result_buf + QCE_RESULT_BUF_SZ;
 
 	return devm_add_action_or_reset(dev, qce_dma_release, dma);
 
-error_nomem:
+error_release_rx:
 	dma_release_channel(dma->rxchan);
 error_rx:
 	dma_release_channel(dma->txchan);
diff --git a/drivers/crypto/qce/dma.h b/drivers/crypto/qce/dma.h
index 31629185000e12242fa07c2cc08b95fcbd5d4b8c..74cc38f3a4eac9bca556a7ee8d7f50a56fadc7c0 100644
--- a/drivers/crypto/qce/dma.h
+++ b/drivers/crypto/qce/dma.h
@@ -34,6 +34,7 @@ struct qce_dma_data {
 	void *ignore_buf;
 };
 
+int qce_dma_configure_fifo(struct device *dev, struct qce_dma_data *dma);
 int devm_qce_dma_request(struct device *dev, struct qce_dma_data *dma);
 int qce_dma_prep_sgs(struct qce_dma_data *dma, struct scatterlist *sg_in,
 		     int in_ents, struct scatterlist *sg_out, int out_ents,
diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
index e62e411dc8f8b24ecb9443b0c7eafb73ecfe8f01..d8d99797c898cbdf052e29189249987e941c787d 100644
--- a/drivers/dma/qcom/bam_dma.c
+++ b/drivers/dma/qcom/bam_dma.c
@@ -33,6 +33,8 @@
 #include <linux/interrupt.h>
 #include <linux/io.h>
 #include <linux/kernel.h>
+#include <linux/dma/qcom_bam_dma.h>
+#include <linux/log2.h>
 #include <linux/module.h>
 #include <linux/of_address.h>
 #include <linux/of_dma.h>
@@ -369,10 +371,8 @@ static const struct reg_offset_data bam_v2_0_reg_info[] = {
 #define P_SW_OFSTS_MASK		0xffff
 
 #define BAM_DESC_FIFO_SIZE	SZ_32K
-#define MAX_DESCRIPTORS (BAM_DESC_FIFO_SIZE / sizeof(struct bam_desc_hw) - 1)
 #define BAM_FIFO_SIZE	(SZ_32K - 8)
-#define IS_BUSY(chan)	(CIRC_SPACE(bchan->tail, bchan->head,\
-			 MAX_DESCRIPTORS + 1) == 0)
+#define IS_BUSY(chan)	(bam_fifo_space(chan) == 0)
 
 struct bam_chan {
 	struct virt_dma_chan vc;
@@ -388,6 +388,7 @@ struct bam_chan {
 	/* fifo storage */
 	struct bam_desc_hw *fifo_virt;
 	dma_addr_t fifo_phys;
+	unsigned int fifo_size;
 
 	/* fifo markers */
 	unsigned short head;		/* start of active descriptor entries */
@@ -402,6 +403,18 @@ struct bam_chan {
 	struct list_head node;
 };
 
+static unsigned int bam_fifo_slots(struct bam_chan *bchan)
+{
+	return bchan->fifo_size / sizeof(struct bam_desc_hw);
+}
+
+static unsigned int bam_fifo_space(struct bam_chan *bchan)
+{
+	/* Preserve the legacy accounting for the default 32760-byte FIFO. */
+	return CIRC_SPACE(bchan->tail, bchan->head,
+			  roundup_pow_of_two(bam_fifo_slots(bchan)));
+}
+
 static inline struct bam_chan *to_bam_chan(struct dma_chan *common)
 {
 	return container_of(common, struct bam_chan, vc.chan);
@@ -530,8 +543,8 @@ static void bam_chan_init_hw(struct bam_chan *bchan,
 	 */
 	writel_relaxed(ALIGN(bchan->fifo_phys, sizeof(struct bam_desc_hw)),
 			bam_addr(bdev, bchan->id, BAM_P_DESC_FIFO_ADDR));
-	writel_relaxed(BAM_FIFO_SIZE,
-			bam_addr(bdev, bchan->id, BAM_P_FIFO_SIZES));
+	writel_relaxed(bchan->fifo_size,
+		       bam_addr(bdev, bchan->id, BAM_P_FIFO_SIZES));
 
 	/* enable the per pipe interrupts, enable EOT, ERR, and INT irqs */
 	writel_relaxed(P_DEFAULT_IRQS_EN,
@@ -613,8 +626,10 @@ static void bam_free_chan(struct dma_chan *chan)
 		goto err;
 	}
 
-	scoped_guard(spinlock_irqsave, &bchan->vc.lock)
+	scoped_guard(spinlock_irqsave, &bchan->vc.lock) {
 		bam_reset_channel(bchan);
+		bchan->fifo_size = BAM_FIFO_SIZE;
+	}
 
 	dma_free_wc(bdev->dev, BAM_DESC_FIFO_SIZE, bchan->fifo_virt,
 		    bchan->fifo_phys);
@@ -651,11 +666,31 @@ static void bam_free_chan(struct dma_chan *chan)
 static int bam_slave_config(struct dma_chan *chan,
 			    struct dma_slave_config *cfg)
 {
+	const struct bam_fifo_config *fifo = cfg->peripheral_config;
 	struct bam_chan *bchan = to_bam_chan(chan);
+	unsigned int fifo_size;
+
+	if (fifo && cfg->peripheral_size != sizeof(*fifo))
+		return -EINVAL;
+	if (fifo && fifo->desc_fifo_size &&
+	    fifo->desc_fifo_size != SZ_512 && fifo->desc_fifo_size != SZ_4K)
+		return -EINVAL;
 
 	guard(spinlock_irqsave)(&bchan->vc.lock);
 
+	fifo_size = fifo && fifo->desc_fifo_size ? fifo->desc_fifo_size :
+		    bchan->fifo_size;
+	if (fifo_size != bchan->fifo_size &&
+	    (bchan->initialized || !list_empty(&bchan->desc_list) ||
+	     !list_empty(&bchan->vc.desc_issued) ||
+	     !list_empty(&bchan->vc.desc_submitted)))
+		return -EBUSY;
+
 	memcpy(&bchan->slave, cfg, sizeof(*cfg));
+	/* Do not retain the caller's peripheral configuration storage. */
+	bchan->slave.peripheral_config = NULL;
+	bchan->slave.peripheral_size = 0;
+	bchan->fifo_size = fifo_size;
 	bchan->reconfigure = 1;
 
 	return 0;
@@ -854,6 +889,7 @@ static u32 process_channel_irqs(struct bam_device *bdev)
 
 	for (i = 0; i < bdev->num_channels; i++) {
 		struct bam_chan *bchan = &bdev->channels[i];
+		unsigned int fifo_slots;
 
 		if (!(srcs & BIT(i)))
 			continue;
@@ -869,10 +905,12 @@ static u32 process_channel_irqs(struct bam_device *bdev)
 				       P_SW_OFSTS_MASK;
 		offset /= sizeof(struct bam_desc_hw);
 
-		/* Number of bytes available to read */
-		avail = CIRC_CNT(offset, bchan->head, MAX_DESCRIPTORS + 1);
+		fifo_slots = bam_fifo_slots(bchan);
+		/* Number of descriptors consumed by hardware. */
+		avail = CIRC_CNT(offset, bchan->head,
+				 roundup_pow_of_two(fifo_slots));
 
-		if (offset < bchan->head)
+		if (!is_power_of_2(fifo_slots) && offset < bchan->head)
 			avail--;
 
 		list_for_each_entry_safe(async_desc, tmp,
@@ -883,7 +921,7 @@ static u32 process_channel_irqs(struct bam_device *bdev)
 
 			/* manage FIFO */
 			bchan->head += async_desc->xfer_len;
-			bchan->head %= MAX_DESCRIPTORS;
+			bchan->head %= fifo_slots;
 
 			async_desc->num_desc -= async_desc->xfer_len;
 			async_desc->curr_desc += async_desc->xfer_len;
@@ -1034,7 +1072,7 @@ static void bam_start_dma(struct bam_chan *bchan)
 	struct bam_desc_hw *fifo = PTR_ALIGN(bchan->fifo_virt,
 					sizeof(struct bam_desc_hw));
 	int ret;
-	unsigned int avail;
+	unsigned int avail, fifo_slots;
 	struct dmaengine_desc_callback cb;
 
 	lockdep_assert_held(&bchan->vc.lock);
@@ -1046,6 +1084,7 @@ static void bam_start_dma(struct bam_chan *bchan)
 	if (ret < 0)
 		return;
 
+	fifo_slots = bam_fifo_slots(bchan);
 	while (vd && !IS_BUSY(bchan)) {
 		list_del(&vd->node);
 
@@ -1060,8 +1099,7 @@ static void bam_start_dma(struct bam_chan *bchan)
 			bam_apply_new_config(bchan, async_desc->dir);
 
 		desc = async_desc->curr_desc;
-		avail = CIRC_SPACE(bchan->tail, bchan->head,
-				   MAX_DESCRIPTORS + 1);
+		avail = bam_fifo_space(bchan);
 
 		if (async_desc->num_desc > avail)
 			async_desc->xfer_len = avail;
@@ -1084,15 +1122,19 @@ static void bam_start_dma(struct bam_chan *bchan)
 		 *  - If a callback completion was requested for this DESC,
 		 *     In this case, BAM will deliver the completion callback
 		 *     for this desc and continue processing the next desc.
+		 * Explicitly sized rings also need an interrupt for partial
+		 * batches whose final EOT descriptor is not queued yet.
 		 */
 		if (((avail <= async_desc->xfer_len) || !vd ||
 		     dmaengine_desc_callback_valid(&cb)) &&
-		    !(async_desc->flags & DESC_FLAG_EOT))
+		    (!(async_desc->flags & DESC_FLAG_EOT) ||
+		     (bchan->fifo_size != BAM_FIFO_SIZE &&
+		      async_desc->num_desc > async_desc->xfer_len)))
 			desc[async_desc->xfer_len - 1].flags |=
 				cpu_to_le16(DESC_FLAG_INT);
 
-		if (bchan->tail + async_desc->xfer_len > MAX_DESCRIPTORS) {
-			u32 partial = MAX_DESCRIPTORS - bchan->tail;
+		if (bchan->tail + async_desc->xfer_len > fifo_slots) {
+			u32 partial = fifo_slots - bchan->tail;
 
 			memcpy(&fifo[bchan->tail], desc,
 			       partial * sizeof(struct bam_desc_hw));
@@ -1106,7 +1148,7 @@ static void bam_start_dma(struct bam_chan *bchan)
 		}
 
 		bchan->tail += async_desc->xfer_len;
-		bchan->tail %= MAX_DESCRIPTORS;
+		bchan->tail %= fifo_slots;
 		list_add_tail(&async_desc->desc_node, &bchan->desc_list);
 	}
 
@@ -1226,6 +1268,7 @@ static void bam_channel_init(struct bam_device *bdev, struct bam_chan *bchan,
 	u32 index)
 {
 	bchan->id = index;
+	bchan->fifo_size = BAM_FIFO_SIZE;
 	bchan->bdev = bdev;
 
 	vchan_init(&bchan->vc, &bdev->common);
diff --git a/include/linux/dma/qcom_bam_dma.h b/include/linux/dma/qcom_bam_dma.h
index d9d07a9ab313288a5a35dbdeb358e7cf7858bbd4..32a321ca0043e3914aae625113bdcacade3f3f82 100644
--- a/include/linux/dma/qcom_bam_dma.h
+++ b/include/linux/dma/qcom_bam_dma.h
@@ -37,6 +37,18 @@ enum bam_command_type {
 	BAM_READ_COMMAND,
 };
 
+/**
+ * struct bam_fifo_config - Per-channel descriptor FIFO configuration
+ * @desc_fifo_size: FIFO size in bytes, either 512 or 4096. Zero keeps the
+ *                 current size. Configure before initializing the channel.
+ *
+ * Pass through dma_slave_config.peripheral_config with peripheral_size set
+ * to sizeof(struct bam_fifo_config). The provider consumes it synchronously.
+ */
+struct bam_fifo_config {
+	u32 desc_fifo_size;
+};
+
 /*
  * prep_bam_ce_le32 - Wrapper function to prepare a single BAM command
  * element with the data already in le32 format.

-- 
2.43.0

