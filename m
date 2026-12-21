Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854822;
	b=eQvW8VzFXHwhk+gmC01IeW/QgKdyduanDM736+kYaVPWSoYuZrKfC43Did6n5olGgr1e
	 zGd4iaxsH/9I9cYGLWLNNIy9prEd2qYhjPPE+wGd/uAtApQZAHEtr6HGv69/T83i7MmYb
	 ZJQkdXBCa7aU3jZuP1tuKA7S5Xlq4EwK3QWBNnlU92ZChx0R4kEGLERqbOsUZuvXA+MhO
	 K/XMHq9U/O8nzX/Aj58XJJBq/V1kqP2dyjZbi42kZFejHsYYbzpl3ErdWbkC69y8W4HwW
	 NKHDjgcqPDeNLrJkeAu9R2IO80icX2QnbyLQjYOZq46ahbNYZmyZ9ckyoEc1jY4XESg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854822;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=T0Oz4aEfFPKCmqvGR+BaLenBO8UH2kYXhwMQBcZYw2Q=;
	b=ABGFIJZ5ktU7pbKlnTdDA2L78WKe7RuP67rW4oy5L+wynvQZ2AccZ8yUcP7mPXe9CB9r
	 S4Weglm9ti24f01HWeel0fd0rYMVv8OE3LNjNs0O6OV/QNlKH5zFMIbUDJDMyr1d7eK1p
	 mit2nJKSYBoxFQ8K1ZCgFr/0qjTlxdnP3+k9yW5A7RnYeAGa7aET2G1oKQJ7V9pQkf+SD
	 c0Zr38Zipq6fMEP8HuY2+iNIjceYXnC6aKQkTw4P+nFxXfBfLCo9sNt5rZSAwtoX9tVgN
	 XjQ6g2PbJn+Q12FHv3hj4kxFC7joZdIUZ7Iww4xCeI10rxlcYu6wn5XZZ5ZoPaaEi/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TdN6kOdq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kFTI405l;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A64A606A335
	for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 12:07:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A64A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TdN6kOdq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kFTI405l
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBVbHr1290225
	for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 12:07:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	T0Oz4aEfFPKCmqvGR+BaLenBO8UH2kYXhwMQBcZYw2Q=; b=TdN6kOdqQyASc8P9
	+oHYCoiqQ8Ge0iUTwwFHI28VUhpB99jp1MvS98Cy+Kq2QCJo9gi78/CwWBqc45X8
	90VVlLvRCuuSmJNUJDPdkUHbyvNpPbmCEzp9qCHNjZzf5NwwLHFcypfBZvxNYH3e
	GXxwucncUjhvMmBS9S2qzuPt+FTbaJH1X3GHguVgEZmTTov3vBBzHTU8rZfx75BC
	68pKteRFakCJU9c9JnxKz47/ViTte71q73Bo96u8rLvOdLYDH+xKxWPZBhp9SqjY
	k2w8W7AmJxv/3MMElplFcoEIT7nK99b7aQUYIiwQCc/m44WFMm5h6p0C3R5xJN1O
	BFz8jg==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq0vx8p8j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 12:07:00 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f7622d0c71so512245ad.2
        for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 04:07:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797854820; x=1798459620; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T0Oz4aEfFPKCmqvGR+BaLenBO8UH2kYXhwMQBcZYw2Q=;
        b=kFTI405l31I3t12gYfmv4uByr+01iz6Q9WhSNyAO2U10Tl/RVF3QdsmBlW25gnS1hN
         xWuBc/EdzFBb5Kd8R0riBozBUd2wZSq8nRzw8W/MFvNLEoxo+kU1GkF3gAQQKbdnVqPT
         yuzFVQ7gD9vAeX/+N/LDDLyJUoRvzo2+8WtdPWT05pv6db5syX2cqiHcfr7s+CQimYal
         4+dTzHufDXJMXhQZD/hNBc+NYazl9mJ6dF3Pyxqw14nVx4kOf+ypCQp1oM3GxZvrSHog
         R1XpGT/eEwJD0FSJ/01lMtppOjIh0b5Y8kjB8u/nStKsgaFc/bPiUZTZiXpalPS0cjVY
         XcvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854820; x=1798459620;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T0Oz4aEfFPKCmqvGR+BaLenBO8UH2kYXhwMQBcZYw2Q=;
        b=OBLtM22yqKHIH3OsGlLDXRlw5r7LRVQE1P2WSMVg+TZJYtqV/T7xxNqizupcvv23G4
         DsDMnhdaEf6q+pPIncAnL0NePDD1baSGOtlxsQcn7ejAeogS4O2eSCgpSvZPUHcHlW2N
         Gy1zSOMHezPMZQiVQOZNZDSR/qDL1Irhs70dXIXTL0Seimafb8az9IFNakXrYLyjL+g4
         sb1L7bwZx1aFFSOUqkqnV/DEbh2iXoA/gX0Lco+lAR4Zv/4yeB/owstV+IXJIMnTOZO1
         8d/fChgOtT70iq1fgSYX6cUv9SHfYAi4GL/KemsCmWHYDAV0r1SASKJXk+y8dp6zPNOl
         4mqA==
X-Forwarded-Encrypted: i=1; AL+hErEjEJTjjPeh9BstcmpYfaIHPnEhUsEr6pSVHTfkr9iOVcdd3QmauT5qoE6JwwKK4eExDvhHJaF6+qGU80Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZP24DmWQTBCKGS7813MoNT4lvZjGS/F36083C6VtUd11VOrop
	ERtesbolRklDIQFUDVLl6X3AfVUV0zGHXRukAqd88RQ44STcjS1TLWYv3Qj8QnnruryKQ31YVoR
	IlS49tDb2ihjaDfdvsyXAB0BO6zc5bwmjpZk6ISwYiAj/tbBGuhJRC/IFibnYYAVb1PA=
X-Gm-Gg: AZFdTZfehEMg4bZZxi0hgYaII9u7wcQ3qxuGoIZIFwyiOXno1QTn+uf8djr50hPVp/O
	t/HVuHWII/G2+PWH++RJwATG5lG5imqYBKCveP9wf+qPa8Y9ObzqRXjPrrYN3DgYDtSr002urxy
	MiIQe6MLajRBHauJ2E6fRkvI8UY4Hly83hVKDDixqzNhp+m824aaeTxgtco11zcB2PahdM1YW6E
	2PL3cEZ+2MTV/bNIC54VDat5vAsbde+/kNRjkjDF5GGqGV03KhNCq9rFeaTEqull73eymuqIi4r
	zMCwAYCdAMvKgLAN7gcNu6FFdpzDNbiOvq+3uLlTlxZJJscraVC7wZL2OfHouG5DvF8QQjvbNms
	D+JD++Zo1XeiZsRtFiCmkN4dGbX0lAuna4jW7Tu50N8ynZIlw22NihUGBccOYbJUNQYDub3HXCM
	Ar78luRFbVaaYpYE9LimJw5Gzbhgw0E4RLDiNyseMI9oBRo8ciMxUBPbbv
X-Received: by 2002:a17:902:f710:b0:2f0:3382:cf52 with SMTP id d9443c01a7336-2f58cca1b70mr57033805ad.15.1797854819915;
        Mon, 21 Dec 2026 04:06:59 -0800 (PST)
X-Received: by 2002:a17:902:f710:b0:2f0:3382:cf52 with SMTP id d9443c01a7336-2f58cca1b70mr57033495ad.15.1797854819419;
        Mon, 21 Dec 2026 04:06:59 -0800 (PST)
Received: from cse-cd04-lnx.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52a056sm44711935ad.69.2026.12.21.04.06.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 04:06:59 -0800 (PST)
From: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 20:06:27 +0800
Subject: [PATCH v4 2/9] crypto: qce: Bound hash input DMA to the current
 segment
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
Message-Id: <20261221-codex-qce-dma-bounds-upstream-20261201-v4-2-86b03b18ed33@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797854805; l=12121;
 i=wenjia.zhang@oss.qualcomm.com; s=20250717; h=from:subject:message-id;
 bh=4PVRwuOl84jCf7VdXA2pk5cNm/P9jM/19OlV1Vobzy4=;
 b=G4hd0Fwlvt2VNM4xf81uI43H7Rei899z0+eFV/Mf9dY5CEPyPwjFDoyqeoPprYbxWVmcQAxWc
 IlRHM//i66CBkEJ8KCpJ3JwpM5bgvvSHZa0GeSMo/5NxHaRG+0p3Rs5
X-Developer-Key: i=wenjia.zhang@oss.qualcomm.com; a=ed25519;
 pk=Of53/+6KgVgPh1R/xUMTbXVCnBiHTmHby8ySh2ShLtw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMCBTYWx0ZWRfX5/FCtLl75U2S
 SxTM4RlKsKCI4gasRvaDbEWvQ0e+2rtb1isd6qxplA3c8BhtmBHBWHtebloFpdBYcX/ndhMabCD
 z5faMS3YQofOeeUMOtBBuPjPIuKVAzc=
X-Authority-Analysis: v=2.4 cv=a6qlZkSF c=1 sm=1 tr=0 ts=6b291664 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=XuS0-k6eNyYusbmaPD0A:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-GUID: j9GJTa-WDcrst7mo1Nu2Qk-21xfFOf4A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMCBTYWx0ZWRfX0htNv55JfIRu
 svdPxkN0ko1681/aKoC8YuRcuFCEfoE76ZxrMKAL2zVTgrJyicteZ51HhOQYs0fpziEll2mH830
 2iJPlVKtvVI2o1pJ09M8fGu76bb90v5idt0YeYskWXUL4+QxtuF8bx9+GWcKngOesI2YG362G4S
 c0J0fcchZIot5QPuQSPjx3jlBSb32poq9bQOq1OeGfXTmCUk81Lf3iJ81Bg8HKgHwCpgHss8IMV
 5Iu3lpjFhtSoc/dWLPNNGhBUjLXxJ9RjDUgY41qcoUmdY6vYXoun5HtLB5QgYqJa4ds2QoSLKcr
 WqQc63QrHPp+gzXt0ox0GZKwVEr0Uh1LybK6tFEJ9/6VY451Td+fNdrLmoGxmCy/Cv2H6kDGQnd
 IesPTqEYM8mDgzCx3OUl8geFxg7QcQK4qWHxWyUlh+gW5ot9vhFaErRN85UydNsxtWMr7IVdvxM
 PGpoES3457lMKRwENoA==
X-Proofpoint-ORIG-GUID: j9GJTa-WDcrst7mo1Nu2Qk-21xfFOf4A
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 suspectscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210030

Hash updates retain trailing bytes for a later submission. Counting
scatterlist entries with sg_nents_for_len() does not shorten the last
entry, so mapping the caller's list can send those trailing bytes to
BAM and exceed the programmed hash segment.

Keep the active source and byte count in the request context rather
than overwriting the caller's request fields. Use them for both the
bounded source table and the hash segment registers. This also avoids
restoring caller fields on completion, enqueue rejection or an early
runtime PM failure.

Use nonblocking allocation for the temporary table: a queued request
can be dispatched on another caller's stack, and its MAY_SLEEP flag
does not establish the current execution context. Keep the mapped count
for descriptor preparation and the original count for unmapping.

Advertise CRYPTO_ALG_ALLOCATES_MEMORY and free the owned table on
completion and submission failure.

Fixes: ec8f5d8f6f76 ("crypto: qce - Qualcomm crypto engine driver")
Link: https://lore.kernel.org/all/sashiko-outbox-242399@kernel.org/
Link: https://lore.kernel.org/all/sashiko-outbox-269755@kernel.org/

Signed-off-by: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>

---
Changes in v4:
- Keep active hash input in reqctx and remove the restore_req plumbing.
- Use nonblocking temporary SG allocation.
Changes in v3:
- Restore caller fields on pre-dispatch failure and rejected enqueue.
---
 drivers/crypto/qce/common.c |   6 +--
 drivers/crypto/qce/sha.c    | 110 +++++++++++++++++++++++++++++---------------
 drivers/crypto/qce/sha.h    |  13 ++++--
 3 files changed, 85 insertions(+), 44 deletions(-)

diff --git a/drivers/crypto/qce/common.c b/drivers/crypto/qce/common.c
index 3081d765a0f2c5965065645303eafd0017f8f208..e0cef5831c93b780e2f839019044dc895053ee07 100644
--- a/drivers/crypto/qce/common.c
+++ b/drivers/crypto/qce/common.c
@@ -156,7 +156,7 @@ static int qce_setup_regs_ahash(struct crypto_async_request *async_req)
 	unsigned int iv_words;
 
 	/* if not the last, the size has to be on the block boundary */
-	if (!rctx->last_blk && req->nbytes % blocksize)
+	if (!rctx->last_blk && rctx->nbytes % blocksize)
 		return -EINVAL;
 
 	qce_setup_config(qce);
@@ -211,10 +211,10 @@ static int qce_setup_regs_ahash(struct crypto_async_request *async_req)
 
 go_proc:
 	qce_write(qce, REG_AUTH_SEG_CFG, auth_cfg);
-	qce_write(qce, REG_AUTH_SEG_SIZE, req->nbytes);
+	qce_write(qce, REG_AUTH_SEG_SIZE, rctx->nbytes);
 	qce_write(qce, REG_AUTH_SEG_START, 0);
 	qce_write(qce, REG_ENCR_SEG_CFG, 0);
-	qce_write(qce, REG_SEG_SIZE, req->nbytes);
+	qce_write(qce, REG_SEG_SIZE, rctx->nbytes);
 
 	/* get little endianness */
 	config = qce_config_reg(qce, 1);
diff --git a/drivers/crypto/qce/sha.c b/drivers/crypto/qce/sha.c
index 1f929b8d7c5a8c3dc977796b4314ede83318125a..4bad4d4cec7b1b90a53f695c561b21607aa6f0f7 100644
--- a/drivers/crypto/qce/sha.c
+++ b/drivers/crypto/qce/sha.c
@@ -6,6 +6,7 @@
 #include <linux/device.h>
 #include <linux/dma-mapping.h>
 #include <linux/interrupt.h>
+#include <linux/slab.h>
 #include <linux/string.h>
 #include <linux/unaligned.h>
 #include <crypto/internal/hash.h>
@@ -31,6 +32,44 @@ static const u32 std_iv_sha256[SHA256_DIGEST_SIZE / sizeof(u32)] = {
 	SHA256_H4, SHA256_H5, SHA256_H6, SHA256_H7
 };
 
+static int qce_ahash_prepare_src(struct ahash_request *req)
+{
+	struct qce_sha_reqctx *rctx = ahash_request_ctx_dma(req);
+	struct scatterlist *sg;
+	int ret;
+
+	rctx->src_nents = sg_nents_for_len(rctx->src, rctx->nbytes);
+	if (rctx->src_nents <= 0)
+		return rctx->src_nents ?: -EINVAL;
+
+	/* A queued request can be dispatched on another caller's stack. */
+	ret = sg_alloc_table(&rctx->src_tbl, rctx->src_nents, GFP_ATOMIC);
+	if (ret)
+		return ret;
+
+	/* Exclude bytes buffered for a later hash submission. */
+	sg = qce_sgtable_add(&rctx->src_tbl, rctx->src, rctx->nbytes);
+	if (IS_ERR(sg)) {
+		ret = PTR_ERR(sg);
+		sg_free_table(&rctx->src_tbl);
+		return ret;
+	}
+	sg_mark_end(sg);
+	return 0;
+}
+
+static int qce_ahash_check_input(struct ahash_request *req, int mapped_nents)
+{
+	struct qce_sha_reqctx *rctx = ahash_request_ctx_dma(req);
+	struct scatterlist *sg;
+	u64 total = 0;
+	int i;
+
+	for_each_sg(rctx->src_tbl.sgl, sg, mapped_nents, i)
+		total += sg_dma_len(sg);
+	return total == rctx->nbytes ? 0 : -EINVAL;
+}
+
 static void qce_ahash_done(void *data)
 {
 	struct crypto_async_request *async_req = data;
@@ -48,8 +87,10 @@ static void qce_ahash_done(void *data)
 	if (error)
 		dev_dbg(qce->dev, "ahash dma termination error (%d)\n", error);
 
-	dma_unmap_sg(qce->dma_dev, req->src, rctx->src_nents, DMA_TO_DEVICE);
+	dma_unmap_sg(qce->dma_dev, rctx->src_tbl.sgl, rctx->src_nents,
+		     DMA_TO_DEVICE);
 	dma_unmap_sg(qce->dma_dev, &rctx->result_sg, 1, DMA_FROM_DEVICE);
+	sg_free_table(&rctx->src_tbl);
 
 	memcpy(rctx->digest, result->auth_iv, digestsize);
 	if (req->result && rctx->last_blk)
@@ -62,8 +103,6 @@ static void qce_ahash_done(void *data)
 	if (error < 0)
 		dev_dbg(qce->dev, "ahash operation error (%x)\n", status);
 
-	req->src = rctx->src_orig;
-	req->nbytes = rctx->nbytes_orig;
 	rctx->last_blk = false;
 	rctx->first_blk = false;
 
@@ -78,7 +117,7 @@ static int qce_ahash_async_req_handle(struct crypto_async_request *async_req)
 	struct qce_alg_template *tmpl = to_ahash_tmpl(async_req->tfm);
 	struct qce_device *qce = tmpl->qce;
 	unsigned long flags = rctx->flags;
-	int ret, src_nents;
+	int ret, mapped_nents;
 
 	if (IS_SHA_HMAC(flags)) {
 		rctx->authkey = ctx->authkey;
@@ -88,16 +127,20 @@ static int qce_ahash_async_req_handle(struct crypto_async_request *async_req)
 		rctx->authklen = AES_KEYSIZE_128;
 	}
 
-	rctx->src_nents = sg_nents_for_len(req->src, req->nbytes);
-	if (rctx->src_nents < 0) {
-		dev_err(qce->dev, "Invalid numbers of src SG.\n");
-		return rctx->src_nents;
+	ret = qce_ahash_prepare_src(req);
+	if (ret)
+		return ret;
+
+	mapped_nents = dma_map_sg(qce->dma_dev, rctx->src_tbl.sgl,
+				  rctx->src_nents, DMA_TO_DEVICE);
+	if (!mapped_nents) {
+		ret = -EIO;
+		goto error_free_src;
 	}
 
-	src_nents = dma_map_sg(qce->dma_dev, req->src, rctx->src_nents,
-			       DMA_TO_DEVICE);
-	if (!src_nents)
-		return -EIO;
+	ret = qce_ahash_check_input(req, mapped_nents);
+	if (ret)
+		goto error_unmap_src;
 
 	sg_init_one(&rctx->result_sg, qce->dma.result_buf, QCE_RESULT_BUF_SZ);
 
@@ -107,10 +150,10 @@ static int qce_ahash_async_req_handle(struct crypto_async_request *async_req)
 		goto error_unmap_src;
 	}
 
-	ret = qce_dma_prep_sgs(&qce->dma, req->src, src_nents,
+	ret = qce_dma_prep_sgs(&qce->dma, rctx->src_tbl.sgl, mapped_nents,
 			       &rctx->result_sg, 1, qce_ahash_done, async_req);
 	if (ret)
-		goto error_unmap_dst;
+		goto error_terminate;
 
 	qce_dma_issue_pending(&qce->dma);
 
@@ -122,10 +165,12 @@ static int qce_ahash_async_req_handle(struct crypto_async_request *async_req)
 
 error_terminate:
 	qce_dma_terminate_all(&qce->dma);
-error_unmap_dst:
 	dma_unmap_sg(qce->dma_dev, &rctx->result_sg, 1, DMA_FROM_DEVICE);
 error_unmap_src:
-	dma_unmap_sg(qce->dma_dev, req->src, rctx->src_nents, DMA_TO_DEVICE);
+	dma_unmap_sg(qce->dma_dev, rctx->src_tbl.sgl, rctx->src_nents,
+		     DMA_TO_DEVICE);
+error_free_src:
+	sg_free_table(&rctx->src_tbl);
 	return ret;
 }
 
@@ -184,7 +229,6 @@ static int qce_ahash_update(struct ahash_request *req)
 	struct crypto_ahash *tfm = crypto_ahash_reqtfm(req);
 	struct qce_sha_reqctx *rctx = ahash_request_ctx_dma(req);
 	struct qce_alg_template *tmpl = to_ahash_tmpl(req->base.tfm);
-	struct qce_device *qce = tmpl->qce;
 	unsigned int total;
 	unsigned int hash_later;
 	unsigned int blocksize;
@@ -202,9 +246,7 @@ static int qce_ahash_update(struct ahash_request *req)
 		return 0;
 	}
 
-	/* save the original req structure fields */
-	rctx->src_orig = req->src;
-	rctx->nbytes_orig = req->nbytes;
+	rctx->src = req->src;
 
 	/*
 	 * if we have data from previous update copy them on buffer. The old
@@ -241,14 +283,14 @@ static int qce_ahash_update(struct ahash_request *req)
 		sg_init_table(rctx->sg, 2);
 		sg_set_buf(rctx->sg, rctx->tmpbuf, rctx->buflen);
 		sg_chain(rctx->sg, 2, req->src);
-		req->src = rctx->sg;
+		rctx->src = rctx->sg;
 	}
 
 	/* hash only complete blocks */
-	req->nbytes = total - hash_later;
+	rctx->nbytes = total - hash_later;
 	rctx->buflen = hash_later;
 
-	return qce->async_req_enqueue(tmpl->qce, &req->base);
+	return tmpl->qce->async_req_enqueue(tmpl->qce, &req->base);
 }
 
 /*
@@ -297,45 +339,40 @@ static int qce_ahash_final(struct ahash_request *req)
 {
 	struct qce_sha_reqctx *rctx = ahash_request_ctx_dma(req);
 	struct qce_alg_template *tmpl = to_ahash_tmpl(req->base.tfm);
-	struct qce_device *qce = tmpl->qce;
 
 	if (!rctx->buflen)
 		return qce_ahash_finalize_zero(req);
 
 	rctx->last_blk = true;
 
-	rctx->src_orig = req->src;
-	rctx->nbytes_orig = req->nbytes;
-
 	memcpy(rctx->tmpbuf, rctx->buf, rctx->buflen);
 	sg_init_one(rctx->sg, rctx->tmpbuf, rctx->buflen);
 
-	req->src = rctx->sg;
-	req->nbytes = rctx->buflen;
+	rctx->src = rctx->sg;
+	rctx->nbytes = rctx->buflen;
 
-	return qce->async_req_enqueue(tmpl->qce, &req->base);
+	return tmpl->qce->async_req_enqueue(tmpl->qce, &req->base);
 }
 
 static int qce_ahash_digest(struct ahash_request *req)
 {
 	struct qce_sha_reqctx *rctx = ahash_request_ctx_dma(req);
 	struct qce_alg_template *tmpl = to_ahash_tmpl(req->base.tfm);
-	struct qce_device *qce = tmpl->qce;
 	int ret;
 
 	ret = qce_ahash_init(req);
 	if (ret)
 		return ret;
 
-	rctx->src_orig = req->src;
-	rctx->nbytes_orig = req->nbytes;
+	rctx->src = req->src;
+	rctx->nbytes = req->nbytes;
 	rctx->first_blk = true;
 	rctx->last_blk = true;
 
-	if (!rctx->nbytes_orig)
+	if (!rctx->nbytes)
 		return qce_ahash_finalize_zero(req);
 
-	return qce->async_req_enqueue(tmpl->qce, &req->base);
+	return tmpl->qce->async_req_enqueue(tmpl->qce, &req->base);
 }
 
 static int qce_ahash_hmac_setkey(struct crypto_ahash *tfm, const u8 *key,
@@ -470,7 +507,8 @@ static int qce_ahash_register_one(const struct qce_ahash_def *def,
 	base = &alg->halg.base;
 	base->cra_blocksize = def->blocksize;
 	base->cra_priority = 175;
-	base->cra_flags = CRYPTO_ALG_ASYNC | CRYPTO_ALG_KERN_DRIVER_ONLY;
+	base->cra_flags = CRYPTO_ALG_ASYNC | CRYPTO_ALG_ALLOCATES_MEMORY |
+			  CRYPTO_ALG_KERN_DRIVER_ONLY;
 	base->cra_ctxsize = sizeof(struct qce_sha_ctx);
 	base->cra_alignmask = 0;
 	base->cra_module = THIS_MODULE;
diff --git a/drivers/crypto/qce/sha.h b/drivers/crypto/qce/sha.h
index cb822fc334dc187cf1c66e2a332822a596ebcef3..e4c7304d4271ff9b62b1ffffaa3b2644cea7dbe7 100644
--- a/drivers/crypto/qce/sha.h
+++ b/drivers/crypto/qce/sha.h
@@ -8,6 +8,7 @@
 
 #include <crypto/scatterwalk.h>
 #include <crypto/sha2.h>
+#include <linux/scatterlist.h>
 
 #include "common.h"
 #include "core.h"
@@ -26,9 +27,10 @@ struct qce_sha_ctx {
  * @digest: calculated digest buffer
  * @buflen: length of the buffer
  * @flags: operation flags
- * @src_orig: original request sg list
- * @nbytes_orig: original request number of bytes
- * @src_nents: source number of entries
+ * @src: input sg list for the current hardware submission
+ * @nbytes: input byte count for the current hardware submission
+ * @src_nents: source table entry count before DMA mapping
+ * @src_tbl: owned source table bounded to the hardware input length
  * @byte_count: byte count
  * @count: save count in states during update, import and export
  * @first_blk: is it the first block
@@ -44,9 +46,10 @@ struct qce_sha_reqctx {
 	u8 digest[QCE_SHA_MAX_DIGESTSIZE];
 	unsigned int buflen;
 	unsigned long flags;
-	struct scatterlist *src_orig;
-	unsigned int nbytes_orig;
+	struct scatterlist *src;
+	unsigned int nbytes;
 	int src_nents;
+	struct sg_table src_tbl;
 	__be32 byte_count[2];
 	u64 count;
 	bool first_blk;

-- 
2.43.0

