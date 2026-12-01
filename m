Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796093716;
	b=CNpX5R2wJQuwRYoRAVMShbhB6LCs9jZGBK1xApIbN6a+W97n5hosZiaLAlY4xcL/cfyz
	 ZEMhljZHZBrGwkNUE44PpIFW95PA+wMQB1tFbsQuUcrgcDJv40O3YUfNLl9byWh/61MVd
	 jdsbYCUA7O66U/BhESuoyXqvuyLObwpFDdOh7SeibTMQqR1d1q/vDFZz5RKsmzCBzjzDI
	 Ox5VnhJGoXmlepK9omHC6pvBbuR8KdTZ/7CZFA0idfdYggy0zFbMO/xJC3PIpw1rKZeDx
	 gDc5ayFHWJ40fwgNW1JNtzbdKho5do/QfJo9KDGL8TRjdRS82sRvzHwZJ9PIFVsnFVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796093716;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4dG/gj0JT2g60PafWOIhQUbdrfYhQKTSGg2uXtjDl14=;
	b=F7UjZ1IxbzrYyrEeS1vSIYtwctP0AxWnhG7d2y2J65emRwXIi2ANzJQILnhjU1OLim4v
	 kb8DsFyyC/vnDeBL0OzOd6t8cLpgcZLkH5jpqZ/09O+dU9r+SG+s8wrd8ROe1oB6SXEWC
	 NSZoBhTADVAuDyYCvjtjlmqirT+07/ChQBujo92Mh5FHBSzzr4/X+H9jK+evSCXnhv3my
	 GG82gPumGS6/j0IhUlTuaRjvePhcu03ho8OvLTxGmRjAvHJGAJ8qq2eHQWsBLTMUdzFB0
	 Vor+BNQnnFCQ5LwCFCJXaHQtkz+D+vg/XFRnrIc4V67wFCzvInoJDWRhzYMkAj3srZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h9RnV4OY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="fZnFdj//";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FD6E606A327
	for <linux-crypto@vger.kernel.org>; Tue,  1 Dec 2026 02:55:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FD6E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h9RnV4OY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fZnFdj//
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12L85h024635
	for <linux-crypto@vger.kernel.org>; Tue, 1 Dec 2026 02:55:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4dG/gj0JT2g60PafWOIhQUbdrfYhQKTSGg2uXtjDl14=; b=h9RnV4OYFaXsE+cE
	YAdl3WXAPdKjhbywl6xHecoObaTDgbpLLaNcCOAVI8ph1L3WfwCTryRnuj3M0tRx
	YGuu5pkhfq6XzKS1E+8tgToIElovuFT/bt6YmgvSpYq8c18BplEE/OqJaJc9ulbi
	9uF6G7uAGbEHwBuqc1CCYFYaJN/4G+84XU6OgGCee/72Owqcr+jw/xeQCy/IBG3N
	0wLw8LBp3vXikwiURNi06OXYp0TvCJI1+xHTUGMWSH1GHTz83IHST+BEyiyXt6vN
	Gs3LHNQyxDorcJpxeh17PtsIEg0bixGPNWKt2Ruj/Knm+b1oEOPpFLY0FNjCG6bt
	V765Gg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ffgsb10-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Tue, 01 Dec 2026 02:55:14 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b44bcdb096so8522582a91.2
        for <linux-crypto@vger.kernel.org>; Mon, 30 Nov 2026 18:55:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796093713; x=1796698513; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4dG/gj0JT2g60PafWOIhQUbdrfYhQKTSGg2uXtjDl14=;
        b=fZnFdj//KlN5ob/M07bFkR1UNUmezO1dCcm9L9+Hi1XqJ8HKUmmSkzr92D9QsYdJ2Q
         J37wRZOtyuUl98yY4NR6TXjTwuEiadyDols/VagOPTkay6A6iWST6vcmu0UsTAUsd0+T
         QSZi8o21x5ZTOqnyboDQz/zAspoUY9xiYB8wJVv1r5h/fx9y5Jzx5kSI5q0e78gn/m12
         MevB/23naNgoZFbzWF+Uepg+1wJXeEUMJm7U0bvD593J0wIafTyTS1XB7t4U0W/TrV2V
         rIowdqykSGryNZhX2/pDl9KDIHKseoIiuWlPfOzouXOT5uE+JzaMXfyMnNZp+HfHugKD
         fijw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796093713; x=1796698513;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4dG/gj0JT2g60PafWOIhQUbdrfYhQKTSGg2uXtjDl14=;
        b=vnCPD8knw2AWSww4C00Dg2CFHJPJw6U2NjaaL+SsJ3TAbIDsQpj4jFo/5B2XM95tdS
         rSRYbrFzagxi6Uv2PRfkAflx+Ric6HDj+Dw3qcLYaJ0Z0mH9m7rDJ7C5o1ASYdx6TA86
         hxVeB4KOkRZKrw0MhnLVtueycDUIx7v/44qunckYSt86rrz5c+7J9FJHZTsy30GDyaGY
         wD36hW7pZWCB7nzyqI/iWlJWAO6giQzXJREU+NLrx7eD2ioq49aHDEoKJh9iXI4TFA/1
         pTEblXZ4BRir8AnmoJErSsjTrWF8RMk4pbYnwSgcl/0nMp4NS60aAG8+HmYU8ZCpul5x
         vupA==
X-Forwarded-Encrypted: i=1; AL+hErEECUBGzjHR0DQcI0R1s9vyjjwcJWpVoVNl8VYYf600h+eJylBIHVMNXCTOHbO4khr1oszKVfG3iXLMT3A=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Qcq0IMxTMKp7dkLfDoFEqmtuI/FCQXRZXkoV9649pEeEnH5Of
	o5T+3ms12jGEofsSwkvwlPEB5soR36jMiB7WxMA6cnY0RWiWXnrIAMEGdNapyIsBIhnJwVdJ2BN
	eXPotOgnwBwSAIdgusWLfiCBENPBQppFpBDTj2HHEufAS9NpkF/rDvtgQPJkSPDHKeO8=
X-Gm-Gg: AZFdTZeLFMbKaH6DzKksehz3EiuHmanWv89xR5ptXwMZlZzYCsrtsDiY7wShpB5mt5m
	/V/D/id9Qv+I+6wtyrYuovDiWC2RukVenMjdDI52stqzdSkW1QPeBmwtULzFko581vYVHMq1Fol
	QBe9+n0bJ28Af4FW2f1Ava2VZTbGaRTKZCpb8tgELs2D67AdGeRFT+WWlBySiQF6HfxQXUJxiJV
	c52JNKmN972cKGdLSB88NWZoBwfJ/Z2/tmK8N1v7AfBft7vgMwja+Wa6stuJgFVi1c2rZ/gIAXI
	os5O62t+SnAxVfv9hXtHI7518kA77WBou7gjAYW/2urTTFSkTBi2YpKVGNWsQi+RE1za4VfouTw
	mD+0A8wDHp0Xl/oh8aUh5W9S48aaRvYIY12yGpzu+C9VqprRxlrh5aLlldevtSD48TEDP9fCKF7
	lua0cfjrfGRDrgyZXVdXxsrbTEiojN1W2+qZ+4ODuQKS7uRDk=
X-Received: by 2002:a17:90a:d2cf:b0:3ac:9772:8da3 with SMTP id 98e67ed59e1d1-3b41c8fed4bmr32621790a91.31.1796093713255;
        Mon, 30 Nov 2026 18:55:13 -0800 (PST)
X-Received: by 2002:a17:90a:d2cf:b0:3ac:9772:8da3 with SMTP id 98e67ed59e1d1-3b41c8fed4bmr32621780a91.31.1796093712720;
        Mon, 30 Nov 2026 18:55:12 -0800 (PST)
Received: from cse-cd04-lnx.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d639fdsm58249565a91.10.2026.11.30.18.55.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:55:12 -0800 (PST)
From: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 10:54:52 +0800
Subject: [PATCH 3/4] crypto: qce - Bound ahash input DMA to the current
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
Message-Id: <20261201-codex-qce-dma-bounds-upstream-20261201-v1-3-c15d01b45bce@oss.qualcomm.com>
References: <20261201-codex-qce-dma-bounds-upstream-20261201-v1-0-c15d01b45bce@oss.qualcomm.com>
In-Reply-To: <20261201-codex-qce-dma-bounds-upstream-20261201-v1-0-c15d01b45bce@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>
Cc: linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        Wenjia Zhang <wenjz@qti.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796093702; l=6020;
 i=wenjia.zhang@oss.qualcomm.com; s=20250717; h=from:subject:message-id;
 bh=G0JEGMtNBcibXdt1YlriUfm9mgHCVEYzVJ7d/imH/Zs=;
 b=r9roeUVbJTiiIlTSatpqZKVsbPC2NJ+B5Heo36NY93KfnAwcT8jNDHPMz0w8fkJLMiBk0mSSU
 2CkyAaD4YyfA+0uljocChckyHajTYb9JdBGuxFVmcWB/352oz1VlrJS
X-Developer-Key: i=wenjia.zhang@oss.qualcomm.com; a=ed25519;
 pk=Of53/+6KgVgPh1R/xUMTbXVCnBiHTmHby8ySh2ShLtw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAxMCBTYWx0ZWRfX62uxbMsB6nZe
 nJazkTwbCnAmvt6HMMHTDrOO+JC7pbg6GmlTfc7c1Cq8g/fW/uayUMTrvYL1ZYwBvPrfXxbSBqO
 00IRg+c8vmtf4ab3GWv1EctQg/rdjT3J15zf/fnQFD2O4tNFXS3KW5hksXw8qvx0vO0skG1vCGm
 E/0IlfYFzYs/ehxXFeQ5uOcenvNhelmEvvvkpSOudKxVtGxAfwRcPTw8Jz/jWSKcQLSiOVfQZHH
 6ut3Mh8LIoe0VZqAuDB9eC/u7Zs7oiB9ypyR7IvGZ9O0ci+D8/JmiXayg+PvNGAEXgXTsc3E0oa
 olCDFzz8t8QhOp2ImBAtgFNwcKOH2mC6NXkAUVvrS9hPB/azm7r7vMOTcFklDGxNLwrFf67fi8z
 o6cdv1wNHUcxWklwa5cVwqCCnoG1nIiBYLzpCaSlut6McKAUj61xVYk4GdOPbY13+a0Fve+pkrl
 3kiNsj3PLfgYAlXTIXQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAxMCBTYWx0ZWRfX9zTvnmCJ/FBZ
 BODFE0EU5ml/qaic1ROYeuSUq20c4p0dTp4BN9FpCh8+e7D7m9aqgv6nft0wCduF1wrcQP3/7QX
 Npm13+EH0LSvqLRkQaZ0NKQRXMrp2wg=
X-Proofpoint-GUID: x965HyYE2iwMb5bU56M4SFzPZC0kqMBC
X-Authority-Analysis: v=2.4 cv=dvpOmFg4 c=1 sm=1 tr=0 ts=6b0e3712 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=7jQtRe_QZthFRmPjBiYA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: x965HyYE2iwMb5bU56M4SFzPZC0kqMBC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 bulkscore=0 clxscore=1015 suspectscore=0
 adultscore=0 phishscore=0 priorityscore=1501 lowpriorityscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010010

From: Wenjia Zhang <wenjz@qti.qualcomm.com>

Hash updates submit complete blocks and retain any remaining bytes for a
later submission. Reducing req->nbytes to the current segment does not
shorten the source scatterlist. sg_nents_for_len() only counts entries,
so mapping the last entry in full can send the retained bytes to BAM as
well. The DMA input then exceeds the programmed hash segment and the
request can fail.

Build a source table bounded to req->nbytes for each hardware submission
and validate its total mapped length. Pass the mapped entry count to DMA
descriptor preparation, while retaining the original entry count for
unmapping.

Free the table on completion and submission failure, and restore the
caller's original source list and byte count if submission fails.

Signed-off-by: Wenjia Zhang <wenjz@qti.qualcomm.com>
---
 drivers/crypto/qce/sha.c | 76 +++++++++++++++++++++++++++++++++++++++++-------
 drivers/crypto/qce/sha.h |  2 ++
 2 files changed, 67 insertions(+), 11 deletions(-)

diff --git a/drivers/crypto/qce/sha.c b/drivers/crypto/qce/sha.c
index 3dca00e53e473d3d2f2cf02cf12bdd38e51dc539..1f7ed0e15afdf1f336a88ba5d03bd19c3a7fd778 100644
--- a/drivers/crypto/qce/sha.c
+++ b/drivers/crypto/qce/sha.c
@@ -31,6 +31,47 @@ static const u32 std_iv_sha256[SHA256_DIGEST_SIZE / sizeof(u32)] = {
 	SHA256_H4, SHA256_H5, SHA256_H6, SHA256_H7
 };
 
+static int qce_ahash_prepare_src(struct ahash_request *req)
+{
+	struct qce_sha_reqctx *rctx = ahash_request_ctx_dma(req);
+	struct scatterlist *sg;
+	gfp_t gfp;
+	int ret;
+
+	rctx->src_nents = sg_nents_for_len(req->src, req->nbytes);
+	if (rctx->src_nents <= 0)
+		return rctx->src_nents ?: -EINVAL;
+
+	gfp = (req->base.flags & CRYPTO_TFM_REQ_MAY_SLEEP) ?
+		GFP_KERNEL : GFP_ATOMIC;
+	ret = sg_alloc_table(&rctx->src_tbl, rctx->src_nents, gfp);
+	if (ret)
+		return ret;
+
+	/* HPG 3.1: input descriptors must match the segment size exactly. */
+	sg = qce_sgtable_add(&rctx->src_tbl, req->src, req->nbytes);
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
+	int i, ret;
+
+	for_each_sg(rctx->src_tbl.sgl, sg, mapped_nents, i)
+		total += sg_dma_len(sg);
+	ret = total == req->nbytes ? 0 : -EINVAL;
+	return ret;
+}
+
 static void qce_ahash_done(void *data)
 {
 	struct crypto_async_request *async_req = data;
@@ -48,8 +89,10 @@ static void qce_ahash_done(void *data)
 	if (error)
 		dev_dbg(qce->dev, "ahash dma termination error (%d)\n", error);
 
-	dma_unmap_sg(qce->dma_dev, req->src, rctx->src_nents, DMA_TO_DEVICE);
+	dma_unmap_sg(qce->dma_dev, rctx->src_tbl.sgl, rctx->src_nents,
+		     DMA_TO_DEVICE);
 	dma_unmap_sg(qce->dma_dev, &rctx->result_sg, 1, DMA_FROM_DEVICE);
+	sg_free_table(&rctx->src_tbl);
 
 	memcpy(rctx->digest, result->auth_iv, digestsize);
 	if (req->result && rctx->last_blk)
@@ -78,7 +121,7 @@ static int qce_ahash_async_req_handle(struct crypto_async_request *async_req)
 	struct qce_alg_template *tmpl = to_ahash_tmpl(async_req->tfm);
 	struct qce_device *qce = tmpl->qce;
 	unsigned long flags = rctx->flags;
-	int ret;
+	int ret, mapped_nents;
 
 	if (IS_SHA_HMAC(flags)) {
 		rctx->authkey = ctx->authkey;
@@ -88,15 +131,20 @@ static int qce_ahash_async_req_handle(struct crypto_async_request *async_req)
 		rctx->authklen = AES_KEYSIZE_128;
 	}
 
-	rctx->src_nents = sg_nents_for_len(req->src, req->nbytes);
-	if (rctx->src_nents < 0) {
-		dev_err(qce->dev, "Invalid numbers of src SG.\n");
-		return rctx->src_nents;
+	ret = qce_ahash_prepare_src(req);
+	if (ret)
+		goto error_restore_req;
+
+	mapped_nents = dma_map_sg(qce->dma_dev, rctx->src_tbl.sgl,
+				  rctx->src_nents, DMA_TO_DEVICE);
+	if (!mapped_nents) {
+		ret = -EIO;
+		goto error_free_src;
 	}
 
-	ret = dma_map_sg(qce->dma_dev, req->src, rctx->src_nents, DMA_TO_DEVICE);
-	if (!ret)
-		return -EIO;
+	ret = qce_ahash_check_input(req, mapped_nents);
+	if (ret)
+		goto error_unmap_src;
 
 	sg_init_one(&rctx->result_sg, qce->dma.result_buf, QCE_RESULT_BUF_SZ);
 
@@ -106,7 +154,7 @@ static int qce_ahash_async_req_handle(struct crypto_async_request *async_req)
 		goto error_unmap_src;
 	}
 
-	ret = qce_dma_prep_sgs(&qce->dma, req->src, rctx->src_nents,
+	ret = qce_dma_prep_sgs(&qce->dma, rctx->src_tbl.sgl, mapped_nents,
 			       &rctx->result_sg, 1, qce_ahash_done, async_req);
 	if (ret)
 		goto error_unmap_dst;
@@ -124,7 +172,13 @@ static int qce_ahash_async_req_handle(struct crypto_async_request *async_req)
 error_unmap_dst:
 	dma_unmap_sg(qce->dma_dev, &rctx->result_sg, 1, DMA_FROM_DEVICE);
 error_unmap_src:
-	dma_unmap_sg(qce->dma_dev, req->src, rctx->src_nents, DMA_TO_DEVICE);
+	dma_unmap_sg(qce->dma_dev, rctx->src_tbl.sgl, rctx->src_nents,
+		     DMA_TO_DEVICE);
+error_free_src:
+	sg_free_table(&rctx->src_tbl);
+error_restore_req:
+	req->src = rctx->src_orig;
+	req->nbytes = rctx->nbytes_orig;
 	return ret;
 }
 
diff --git a/drivers/crypto/qce/sha.h b/drivers/crypto/qce/sha.h
index cb822fc334dc187cf1c66e2a332822a596ebcef3..e503dcb34f5fb4baae67d9b28f08be1292b8ce79 100644
--- a/drivers/crypto/qce/sha.h
+++ b/drivers/crypto/qce/sha.h
@@ -29,6 +29,7 @@ struct qce_sha_ctx {
  * @src_orig: original request sg list
  * @nbytes_orig: original request number of bytes
  * @src_nents: source number of entries
+ * @src_tbl: owned source scatterlist bounded to the hardware input length
  * @byte_count: byte count
  * @count: save count in states during update, import and export
  * @first_blk: is it the first block
@@ -47,6 +48,7 @@ struct qce_sha_reqctx {
 	struct scatterlist *src_orig;
 	unsigned int nbytes_orig;
 	int src_nents;
+	struct sg_table src_tbl;
 	__be32 byte_count[2];
 	u64 count;
 	bool first_blk;

-- 
2.43.0

