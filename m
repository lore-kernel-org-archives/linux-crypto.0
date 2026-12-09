Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841643;
	b=Ad6In9eq3ukUjf8pZse0PDYeNDxXDPb6BvW4FUSs73Ula282/ZltXyQaSpN0AbVhWiKL
	 Oczo3ExklQMzJa2Nmp/H0J44pMD6Uy6XJb3z5w7ic5M8QQ4yNf+FPwHmZpUcowrHRCVhv
	 d6vab7K+/MUo+RlobWvrJjJrbkDstdEE2iTf2ZmFC2OflalMGA30SuJdrp5FiNe1SC8K4
	 FeibUnVOpmxyO0p5vcr1INfFjRloMvBS1ZCS/cd1YjRu/tQaH+J5RcA2vnPfkl3uQ5WBd
	 IZfRbCe6xxOYSSkJFZbSiO9UeVb3B5Y0fU5KFLvYX6qISCdLWaehoOC7Glj5A7/IoBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841643;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=H8TWTqoFvk3KpVkEluc97RbTPzEn6XvgUf9BDT9tB5A=;
	b=XtegmF88wE5beW2GPDYEHzBI2SCIOK3MgDm4mGPBFccBEyxDWZRv2NVDca/AShmq9dFD
	 SpHKfrt5V6yzhQsVAsSLvj4JF0L8TjU1o+cmq6G/21/ZVMsHz2C7lxFonbaMvTromnsa8
	 CO5JpkBSMzo4GsQBZ8qB8qaKC5OJKP0Hq8dztFKI9a8CHExA4yIfjbx461xcJvuqWNwju
	 Zo4iCJb4wJ/DztQZMZhW9R4KHsJO3GkrFzPhgh4xkSl+XFAo/cztcLRVmC5SoODaHeja1
	 znul/1CVQPrKbLBsmH7ORzgeF8swAWPlNXYKOst6PrFCwKRfQuWt5L1b+FJSO1prumQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lYjfmf5J;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VqS8l5N3;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B844606A682
	for <linux-crypto@vger.kernel.org>; Wed,  9 Dec 2026 18:40:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B844606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lYjfmf5J;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VqS8l5N3
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9EMGUG2019515
	for <linux-crypto@vger.kernel.org>; Wed, 9 Dec 2026 18:40:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	H8TWTqoFvk3KpVkEluc97RbTPzEn6XvgUf9BDT9tB5A=; b=lYjfmf5JsWl7Z0FP
	C5Egp4pSMo4ju2H6X43diDgqTyL3q37uRMToDTdd0JHJFIn7QugbVozUOoRMbxjD
	InOtY4WUourTb8nRs/5NFoEvnKXiyP6wEcn97fJaOV9+piZfJF9GDohKOzw5p7th
	jOWgnUKOQDZyMUEdBzXL9y+CZzbh3INA5cmnk7f0Zr3Y4oipCwDeod56IKD3hVqg
	K+DycrzpEAFJkam6XhxW7Hns6AdTauPy6CBBIm4cnOWyOxCrpyvujjTEvwJgvgvf
	FtdxEbE174uY06qaLL8+6sCaM+M8YzsZM6xzrIJqjNEHDa63VycWBod3/0GGkOTp
	5qxpNg==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8pn9dk8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Wed, 09 Dec 2026 18:40:39 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e0e9e61bc9so972654b3a.1
        for <linux-crypto@vger.kernel.org>; Wed, 09 Dec 2026 10:40:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796841638; x=1797446438; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H8TWTqoFvk3KpVkEluc97RbTPzEn6XvgUf9BDT9tB5A=;
        b=VqS8l5N3Y1bFiN6llTpIhjEWRpG+pjeOrSSjLoFsYEuY0G3X16ahk0W3F+qS4YP2qP
         ftXytjs9AUyFEkYZvrm/NI6HbYt2bjv4kj4XYz1k0YKwErDwaE4k0ergGXvPViaPyEe+
         QQVHxJrVG7f6g+F4OlO6VYfyhi/kz6cfSLzzOI9oT/mNEIIUsPHKFm+0RiiDVI6zOqG3
         fP496lT5P/XNMDhNB9H+rOVtUQLiu4EWZiLtAbHgJwbrIvStyJ6D8/u14Yk0gEup0buE
         qKa3fYORhCGJtkDqwINhG1B5/QTkdVsq1DlTKOdUm+vouVBn1LYj56g15z1KGQkBq2Mx
         EUTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841638; x=1797446438;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H8TWTqoFvk3KpVkEluc97RbTPzEn6XvgUf9BDT9tB5A=;
        b=OtBC6+tpEhr1RkeVJtTYHOYLM1l4B3oqsfYQ+Oc5RN7sBrxQHGIp+uyc3UERtlEq+/
         NU04qy15aZmT419bHtv6h6b9u3AbHYCJtsVSdkR8ZWJfw9pcgTYvcldAkkHnOk+8MR+9
         bqethDPoIyPo3wgCEb5kpRtZ+vLg+VSWsvuGOCMxyT2CF9iX7Nw18RtYGRsg2KD/maMk
         vkV3S2Y3szlns5atUUF6MOWtRkIK8TD0Pn8UhfVLYYzbJOgJN+AVc0GwRzb4Awv5uIr8
         qxBpim8TJGaFU/DxpNIc6cKh0RMG2scA2E5p/sj+uogQu4EGwTK5mzhipgx0cEqAP+Pq
         myFw==
X-Forwarded-Encrypted: i=1; AL+hErHbVLCH5dFXlYag4oNYqgT/qEv+TSQpe8p0r9SaapChRdaPrFV6XLsfwEMhNRi6cWgwnKKiYuTLnrD4q+c=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwripIXN9PJ9OxpN03Aj98DUbEh1dhlGLvIzwzXg6YZLGPZJMd
	2h0As8btVa3vbGyPzOPB6Rvb1ofbFTAen6BXzkPpOSHbjULczss4kq6eRIoC1fxegqFYMy2fnkR
	jcuYmrZZlKKzuVEk0zCvK5hk9023hagL6Gcq2iybC2GFA/mPq+PFaQkmzEd3Z0FG5hsk=
X-Gm-Gg: AZFdTZd2iF8iEcG9bPjhf/kTnK6XzTZ0khpkiYCpW9PCce4Gw3q4zn7oXT2o9iDQuWe
	6aiZWntjFU0OfDD4EBBDBqdM2mdrW4IpNDRXKJ1bNFSEfg+c1glV+pNb1iaExvdSw8he86/8SJF
	4h5Y4xDGrkm7kZ9EIr1XMtsN7oW53w1C0cu13L8g7wNINE0gY6z4YoZefyi1jefSJs1EJkRjhjY
	3KvUEcKZ/IBqZZVPznnByGbFKrifATf3qGKpRu629+VdFQ4cLOKsOkkwQs2sxWT0RiiMhwFO2pA
	FjkKtldaGaIVMeKVQmKwfdmgWAc01a6PmWe3f6cQsicrC55e43M+Ajat2vDd3RBr+UeLZKLftwO
	MLPbTmSfEkSI2AZMZyQnQZjbWD3e7Jl2trS24IY+DN/zaU4NL/iCq6WGPyBZeNlPwdolq7BdRk9
	vuLKb71lCnZzcFnmSh4uer8H50yDofkEeSb4twRByOAMV5XA==
X-Received: by 2002:a05:6a00:1c8e:b0:8e2:a121:fe2d with SMTP id d2e1a72fcca58-8e4fffab326mr3694035b3a.48.1796841637667;
        Wed, 09 Dec 2026 10:40:37 -0800 (PST)
X-Received: by 2002:a05:6a00:1c8e:b0:8e2:a121:fe2d with SMTP id d2e1a72fcca58-8e4fffab326mr3694010b3a.48.1796841637133;
        Wed, 09 Dec 2026 10:40:37 -0800 (PST)
Received: from cse-cd04-lnx.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fcd79224sm2299191b3a.56.2026.12.09.10.40.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:40:36 -0800 (PST)
From: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 02:39:36 +0800
Subject: [PATCH v2 8/8] crypto: qce: Bound skcipher input DMA to cryptlen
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
Message-Id: <20261210-codex-qce-dma-bounds-upstream-20261201-v2-8-0031e63a95bc@oss.qualcomm.com>
References: <20261210-codex-qce-dma-bounds-upstream-20261201-v2-0-0031e63a95bc@oss.qualcomm.com>
In-Reply-To: <20261210-codex-qce-dma-bounds-upstream-20261201-v2-0-0031e63a95bc@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
        Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>, Vinod Koul <vkoul@kernel.org>,
        Frank Li <Frank.Li@kernel.org>,
        Stanimir Varbanov <svarbanov@mm-sol.com>,
        Thara Gopinath <thara.gopinath@linaro.org>,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        linux-crypto@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        dmaengine@vger.kernel.org,
        Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796841604; l=5708;
 i=wenjia.zhang@oss.qualcomm.com; s=20250717; h=from:subject:message-id;
 bh=FL9inkY5aqmfvsdvfKqJMcrQ0ySxzYJym+T6ynOp1EM=;
 b=WHwxOnoaCHgB1dmWzy9RJS5P6VyL4fhHHz0kjEGH470PEsx2rLEN+dV/F6y1RF0M4T0TKdKW6
 8fVV+kZer2/DLil2N2eshUU6kGtfqb2yBCsd1rFzTOc5c48bqXdj99B
X-Developer-Key: i=wenjia.zhang@oss.qualcomm.com; a=ed25519;
 pk=Of53/+6KgVgPh1R/xUMTbXVCnBiHTmHby8ySh2ShLtw=
X-Proofpoint-GUID: 9UbpEzX1PNd3al2xxXlvKv-BAKdSwajg
X-Proofpoint-ORIG-GUID: 9UbpEzX1PNd3al2xxXlvKv-BAKdSwajg
X-Authority-Analysis: v=2.4 cv=W+etxhWk c=1 sm=1 tr=0 ts=6b19a0a7 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=auT26xJbKrt_Gqq7XJYA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MCBTYWx0ZWRfX1ty0FbEDs7ev
 AGpyGAlXjPBp6wXIRfPZxhbqAJPC7t5bNVWpG0wNL/g9fBVM0JNTQ+D7k67e9ZsD4ztbVY5ZaL+
 XCqcIWqjHl7ce/9oaJtoisYuwhhgQGY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MCBTYWx0ZWRfX0hEy/KmvUmTN
 TgbsE3vM5nIOB4pugSF1gPjlnaC625Kf9ti9pYjh6ZGhQVS4i4tjNhbKnri5+XiEUmDmd09cp6a
 kRtY+qXliB8ik2V+JREAdX4VWBu8pS/179iwlvO40SrNzOHG4JBp0eHDh6UbIohAoZTv4mHiw5E
 uRZd2bT1i96h+PYVxi57AWdIJMeQQOdQ2YVgri0pRogNGn1tDj9bywc3kE1tiZeCl/93wqP90hB
 +aj7w4938tqQPwTG71gBkZU7rqaSGWRRDtuoOPuJjATXVJw+DrCBD7td/nW6ZHpMCb2awjuTPCp
 bUWRU9yRL4tGBrVFDh1QkCtCEZnNq2xnfhEPaLx7H03WbAQc8cpEHqM6VoKsOXOL8VeEfGPuGuL
 FXQBrTXFlF7MOfTmNgDRiRvga/0/VN36BvDcCdyehU6XeVs4S8cbSw3sdgKWVwXnSZWu2kzdeKD
 FDtdqde2VjZnxZ3Jm6Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 adultscore=0 malwarescore=0 lowpriorityscore=0
 phishscore=0 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090070

sg_nents_for_len() counts entries covering cryptlen but does not shorten
the final entry. Mapping a separate source list in full can therefore
send trailing bytes beyond the programmed cipher segment to BAM and
prevent completion. In-place input also needs to exclude the output
result buffer, even when DMA mapping merges it with the payload.

Build a bounded source table for separate mappings and use a mapped
prefix view for in-place requests. Validate the input length against
cryptlen, keep original entry counts for unmapping and release owned
tables and views on completion and failure. Terminate prepared DMA
work before releasing its mappings when submission fails.

Prepared with assistance from OpenAI Codex.

Fixes: ec8f5d8f6f76 ("crypto: qce - Qualcomm crypto engine driver")
Link: https://lore.kernel.org/all/sashiko-outbox-242397@kernel.org/

Signed-off-by: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
---
 drivers/crypto/qce/cipher.h   |  5 +++-
 drivers/crypto/qce/skcipher.c | 66 ++++++++++++++++++++++++++++++++++++++-----
 2 files changed, 63 insertions(+), 8 deletions(-)

diff --git a/drivers/crypto/qce/cipher.h b/drivers/crypto/qce/cipher.h
index daea07551118d444d2f749588bdfe2ae2c6c553f..c24dc170f141d48f2c402659e5148e33dd7b0132 100644
--- a/drivers/crypto/qce/cipher.h
+++ b/drivers/crypto/qce/cipher.h
@@ -28,7 +28,8 @@ struct qce_cipher_ctx {
  * @result_sg: scatterlist used for result buffer
  * @dst_tbl: destination sg table
  * @dst_sg: destination sg pointer table beginning
- * @src_tbl: source sg table
+ * @src_tbl: owned input SG table bounded to cryptlen
+ * @src_view: input prefix view of a shared destination DMA mapping
  * @src_sg: source sg pointer table beginning;
  * @cryptlen: crypto length
  */
@@ -41,7 +42,9 @@ struct qce_cipher_reqctx {
 	struct scatterlist result_sg;
 	struct sg_table dst_tbl;
 	struct scatterlist *dst_sg;
+	struct sg_table src_tbl;
 	struct scatterlist *src_sg;
+	struct scatterlist *src_view;
 	unsigned int cryptlen;
 	struct skcipher_request fallback_req;	// keep at the end
 };
diff --git a/drivers/crypto/qce/skcipher.c b/drivers/crypto/qce/skcipher.c
index aecfa2021b384df2d9c727abde665e0d19e8bc8e..d60fb941cc69d377b68d48bad73bcd7536b5f965 100644
--- a/drivers/crypto/qce/skcipher.c
+++ b/drivers/crypto/qce/skcipher.c
@@ -25,6 +25,39 @@ MODULE_PARM_DESC(aes_sw_max_len,
 
 static LIST_HEAD(skcipher_algs);
 
+static int qce_skcipher_prepare_src(struct skcipher_request *req, gfp_t gfp)
+{
+	struct qce_cipher_reqctx *rctx = skcipher_request_ctx(req);
+	struct scatterlist *sg;
+	int ret;
+
+	ret = sg_alloc_table(&rctx->src_tbl, rctx->src_nents, gfp);
+	if (ret)
+		return ret;
+	sg = qce_sgtable_add(&rctx->src_tbl, req->src, req->cryptlen);
+	if (IS_ERR(sg)) {
+		ret = PTR_ERR(sg);
+		sg_free_table(&rctx->src_tbl);
+		return ret;
+	}
+	sg_mark_end(sg);
+	rctx->src_sg = rctx->src_tbl.sgl;
+	return 0;
+}
+
+static int qce_skcipher_check_input(struct skcipher_request *req,
+				    int mapped_nents)
+{
+	struct qce_cipher_reqctx *rctx = skcipher_request_ctx(req);
+	struct scatterlist *sg;
+	u64 total = 0;
+	int i;
+
+	for_each_sg(rctx->src_sg, sg, mapped_nents, i)
+		total += sg_dma_len(sg);
+	return total == req->cryptlen ? 0 : -EINVAL;
+}
+
 static void qce_skcipher_done(void *data)
 {
 	struct crypto_async_request *async_req = data;
@@ -52,6 +85,8 @@ static void qce_skcipher_done(void *data)
 	dma_unmap_sg(qce->dma_dev, rctx->dst_sg, rctx->dst_nents, dir_dst);
 
 	sg_free_table(&rctx->dst_tbl);
+	sg_free_table(&rctx->src_tbl);
+	kfree(rctx->src_view);
 
 	error = qce_check_status(qce, &status);
 	if (error < 0)
@@ -75,6 +110,8 @@ qce_skcipher_async_req_handle(struct crypto_async_request *async_req)
 	gfp_t gfp;
 	int dst_nents, src_nents, ret;
 
+	rctx->src_tbl.sgl = NULL;
+	rctx->src_view = NULL;
 	rctx->iv = req->iv;
 	rctx->ivsize = crypto_skcipher_ivsize(skcipher);
 	rctx->cryptlen = req->cryptlen;
@@ -131,22 +168,34 @@ qce_skcipher_async_req_handle(struct crypto_async_request *async_req)
 	}
 
 	if (diff_dst) {
-		src_nents = dma_map_sg(qce->dma_dev, req->src, rctx->src_nents, dir_src);
+		ret = qce_skcipher_prepare_src(req, gfp);
+		if (ret)
+			goto error_unmap_dst;
+		src_nents = dma_map_sg(qce->dma_dev, rctx->src_sg,
+				       rctx->src_nents, dir_src);
 		if (!src_nents) {
 			ret = -EIO;
-			goto error_unmap_dst;
+			goto error_free_src;
 		}
-		rctx->src_sg = req->src;
 	} else {
-		rctx->src_sg = rctx->dst_sg;
-		src_nents = dst_nents - 1;
+		src_nents = qce_dma_sg_prefix(rctx->dst_sg, dst_nents,
+					      req->cryptlen, &rctx->src_view, gfp);
+		if (src_nents < 0) {
+			ret = src_nents;
+			goto error_unmap_dst;
+		}
+		rctx->src_sg = rctx->src_view;
 	}
 
+	ret = qce_skcipher_check_input(req, src_nents);
+	if (ret)
+		goto error_unmap_src;
+
 	ret = qce_dma_prep_sgs(&qce->dma, rctx->src_sg, src_nents,
 			       rctx->dst_sg, dst_nents,
 			       qce_skcipher_done, async_req);
 	if (ret)
-		goto error_unmap_src;
+		goto error_terminate;
 
 	if (!qce->config_before_dma)
 		qce_dma_issue_pending(&qce->dma);
@@ -164,7 +213,10 @@ qce_skcipher_async_req_handle(struct crypto_async_request *async_req)
 	qce_dma_terminate_all(&qce->dma);
 error_unmap_src:
 	if (diff_dst)
-		dma_unmap_sg(qce->dma_dev, req->src, rctx->src_nents, dir_src);
+		dma_unmap_sg(qce->dma_dev, rctx->src_sg, rctx->src_nents, dir_src);
+error_free_src:
+	sg_free_table(&rctx->src_tbl);
+	kfree(rctx->src_view);
 error_unmap_dst:
 	dma_unmap_sg(qce->dma_dev, rctx->dst_sg, rctx->dst_nents, dir_dst);
 error_free:

-- 
2.43.0

