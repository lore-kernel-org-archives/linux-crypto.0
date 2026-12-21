Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854850;
	b=IyFjZ37qzSmMHgm6Q6I5bTZ34vSDSuU+DdFLnqNN2iMfEH2/v2XG3gn5k096qpgdOEef
	 9dSblshyqy+NZlysdaT6FPGTKIvBMC+Qt9V6u8//AtjlvNrL4gMQqzsQJdKqWSjIS0mON
	 U3u7AO6tJvQOOH7GAQrA+H21dxX5LbBdcLOKR+fyVVl+LfJZ8LfSpvXZDAM0/q3F5+t68
	 ukGBHxA4eCnGeJi4jOkJHY90HOHcE80PHga1uy05AT5VBGxERCdcoZZvpGnOibnLrpPfm
	 jsv5BmQ8Xmwj0gEU372nFwQ3vPnlZN8A+p4UnoVPLy4W1QLN/1rInI+LcwzD2iVBRVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854850;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rnmWBZeB9hKKHsnHuLVeIgPR65L19lYGDhXTTsWwe/U=;
	b=gK8JPF5JqaFM4y59DAy9sdUUU4H2RKaX+9FlOUTvEs9QMETd8bhbTBe7MozmmUwBubS0
	 AoHtfRXmcm0XVYq8UTNVc+cViHqqPvd4B8au/Mwm9C7kw/yf/2X4BlO0lqinrEc0573ed
	 jFq0C8BGH/96GXPpcncQorWL7Ly8TeDuwo4EYR+h/mjZSch91lhCZGGK+R9qMlMIHDav2
	 zZs53io9N5XCrK1lCWLVgFXgpC73lGMOK/aNp7fy9GdKTcqWN6Qvp0wm/6oBbqDr0smpG
	 KJGnaNuBrzZjGirGdqZx1BwvemvtKLHeHhH6rDhGR7GYoZor77UW2wB9l+/SZxS2Ahw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oO+J5pwA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VbwlHn3N;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDFF9606A332
	for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 12:07:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDFF9606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oO+J5pwA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VbwlHn3N
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBVAeu2349937
	for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 12:07:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rnmWBZeB9hKKHsnHuLVeIgPR65L19lYGDhXTTsWwe/U=; b=oO+J5pwAQ48OahF6
	d1Wgkqx/eVhinNUnNG6AY0JGYB2QrbRLfAzXmFmca5a3Uhc6yTYscwUGU4loF5ej
	Uh3MhyfUkoHxqIcHSfTcDZUabelDv7mNOyZymbjiKESQtaLKE0MXPYXD7QMonaOC
	r6Y/LJSahpNA6RhT/V+KbC4tBZiquRHaeEuXB+nyF6mlH/8N9hFrqvgMi9b3/Xmo
	yKuy6KIKa0RpJwUf3lJb8veqlW0JncfRdPzBHOixI/MiO+ynmbzEDII5RWPwfEjZ
	DcEjD1nUFxTbsUW1PCmghgKCnXBp7Dd5C3POAu5d2pQtoEEFqz36Ll3tikQjqKdc
	TjdCyw==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy1j93y2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 12:07:29 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f02c63901aso38862775ad.3
        for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 04:07:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797854848; x=1798459648; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rnmWBZeB9hKKHsnHuLVeIgPR65L19lYGDhXTTsWwe/U=;
        b=VbwlHn3N+XMnzCnSdPha3bNa7NMOTJkiujCTmEHJGdAUSkNGShRx/1w6IE9vPHCZNp
         NZStMmGXpXDI1c5EuxPa1haHVLaEqzo2Q2jEKvfuMXJq75S3ErYnM2AcdjhRyPZM2O7I
         xTKwcLJcr/TJyNX9VK8kIjxhMfzyabMvPFWnftNSZuC5a+T/OOYdNh9nlEsO5FUb4vfM
         J6hFlrpDw9iu8mb20oHpeKQi10LVQkQV3eCAHs1iiHal3AsN2+YgtkhI/bQ3ZgyK1k2V
         Vs3oCVg9Uz0eo1gFDMntzZ2FFGr0IAcz269Jai4GS+o2kH7nS8M+TTe4OGzH12F4XM6q
         ipfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854848; x=1798459648;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rnmWBZeB9hKKHsnHuLVeIgPR65L19lYGDhXTTsWwe/U=;
        b=hdWn3gJyFeN9otsO+SsE8ybGIMwTaGL6Vgtola4TdoR+RvuyTzcHXzAjXW4PtPeHOQ
         xFwtSbzItCs9A8vBJgMZEQnuSS0KiAshDvijEOHFfMbjTdn35IPFre272nNI7/i9IHd3
         sWd3YRLdLBJtLB1EDNXgO1gdc0F7F2Ac7GGIZT410eE6/I0Cl40DIzXCtvDBnNCbT46k
         x15gc9xvjO0qNy2LqH+/8nO8iZAhr7r1mCprz4hS0haPdiwiXw8MmPLQJeNrjGtjYcJv
         69demZBsp2Y2/s6ujDyPrQ+Xn25AmmzdbPUlMQVihaK0vAJ+JJOO8ihkPjSbqtl6Mvch
         TMyg==
X-Forwarded-Encrypted: i=1; AL+hErGx3EN3pYXLg7gZvanzlNbMChAeYiz3pGo4ZTFTL776zr7/A54qkGp4Z0sdqzUa+fPIhgnT4oK/0bR/sZQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7axOwKGriQ96GQMomqqyqapNRYiZ/GrxsNOb3LZSSt4TNDxAf
	wI2d3YXGtumOv8Hmkl0G89nR4/vVQDVxfaIEB8XkjDQQXgd84tNY+d9ASMZx2YubFKeFqm9OeZM
	97Jalb7fYB6n1Ja7CPBytjBHZdfbAGcIEVysghyhQPNpbRXiqOLV6wmmuZVJoJk+LJAY=
X-Gm-Gg: AZFdTZfOywhEkiNx1PEvLK4C85mlhE/Vr2EJHONISHhgyJGARFm7Jpz0thtHSBHf6lP
	40QIGyePJo3ibl7AlDugrEdMSs+6cHG7/vETK8B7DJUBpx3Fe95yCH+wf6Z5NT+TE1RxXKZ+yzd
	kwbGyo7z/J0HD873il+C+kcRe6HZUmgPJD/yXNzP1dA126zCSO/jHRXV07D85YQZeSsGP0xSQ89
	rKDZY8ExuxRuRcQiNkCvNzze2Y0ArhtelGNzh1s2R1BDX3jPTGP1wtYF4+IWk0CU63IcU9tasjc
	/iy6Ypn01OYBqqwM/Kj72Lpnvcq59SUEo+yCZMKPdCxH0LgKkYfDqh9xWN6FHxNy9PJKIZ0eYa2
	FdUKKL+Hu5xu9T6Fr9R4VkTsUy7FC5WBdMgvpjZo7NmBWeeuuYnqBEqwkUZilxMYDAe2ADTHu1T
	pB6dyRO8GqRBZZ7akzVYRz5VyWUWVatjycMu3vUpex28tsKdoMgyVrbpVA
X-Received: by 2002:a17:903:2986:b0:2f7:1764:8889 with SMTP id d9443c01a7336-2f7176489bamr35796805ad.37.1797854848401;
        Mon, 21 Dec 2026 04:07:28 -0800 (PST)
X-Received: by 2002:a17:903:2986:b0:2f7:1764:8889 with SMTP id d9443c01a7336-2f7176489bamr35796455ad.37.1797854847804;
        Mon, 21 Dec 2026 04:07:27 -0800 (PST)
Received: from cse-cd04-lnx.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52a056sm44711935ad.69.2026.12.21.04.07.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 04:07:26 -0800 (PST)
From: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 20:06:34 +0800
Subject: [PATCH v4 9/9] crypto: qce: Bound skcipher input DMA to cryptlen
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
Message-Id: <20261221-codex-qce-dma-bounds-upstream-20261201-v4-9-86b03b18ed33@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797854807; l=6443;
 i=wenjia.zhang@oss.qualcomm.com; s=20250717; h=from:subject:message-id;
 bh=0Gpjtuuma04BEe811XQ9Okvr3TJTSKu6KRve3K+/dD8=;
 b=6U1NjNjc4k3feUJu5+8WEQ1kcDjapAjUVKfDfcHmNe5mVt0VwRSNCplWmYeCKO2RNyN6bZ7nl
 noYGzzSOJIKAc/HexAmIWJVQZthhRxRXaXy53By0UsAGXBrYMQYv0oQ
X-Developer-Key: i=wenjia.zhang@oss.qualcomm.com; a=ed25519;
 pk=Of53/+6KgVgPh1R/xUMTbXVCnBiHTmHby8ySh2ShLtw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMCBTYWx0ZWRfX2rGB4sVcGkno
 M1eS/z552IRuJYHb43Io9p6ulXwx+aHGctjkt2+ixGplz4OwvIInn0cnUdtA+eBmTcCRH7vawWb
 5pWfWrMoOe3FtaiFQO4v3koTzkVctk4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMCBTYWx0ZWRfX+j01l9me1S3+
 HNXPU3FyXu+5gPNeQcLrguKbR+uNYPaXM591Bk5kx+KwAFliBSUvaD3WJScaPFmKZZfwbzBn5d3
 kejpDieV/163R8zZeVxLsaiorcxRyFdfy13ex+yi5NEVnsl6ycpWphOsSchRNLJfHoczFO5v1Uj
 0Imx3Y6X1kZj/d0V46b8a91C5lbkJ/SCgYgSzWmSa+iLla0vIw0A3L9qn26in49fVgERan1nRHJ
 /+O6eW6z9K59aA8NsS36d17Q/AYnoxLi0yo8XPHyXX7pWDMv1oyFjrjuger/bk5ujA3jN12xDzG
 C+m6Y6OMgPODJY88nWpYLg9E5wu6KKughFHOj4UPMM2hgcvX6dCiwDBHPYtUMsNoKUxDbc7s5PD
 VaxjdQL2uFfwvWI/ys8ncdfzqLREKzRVFw7uIGcojd2CDxwFGaWrRD7GPhr2GdPbJ0THIi2tVGs
 JnvAMvdYRlHpMFlExtw==
X-Authority-Analysis: v=2.4 cv=Y95tIReN c=1 sm=1 tr=0 ts=6b291681 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=5T2LmQxqQQEWWdWuVYEA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: JJSLWVIJNtbXrdDu6Pj4ycA-x6QtpcP8
X-Proofpoint-GUID: JJSLWVIJNtbXrdDu6Pj4ycA-x6QtpcP8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210030

sg_nents_for_len() counts entries covering cryptlen but does not shorten
the final entry. Mapping a separate source list in full can therefore
send trailing bytes beyond the programmed cipher segment to BAM and
prevent completion. In-place input also needs to exclude the output
result buffer, even when DMA mapping merges it with the payload.

Build a bounded source table for separate mappings and use a mapped
prefix view for in-place requests. Use nonblocking temporary table
allocation, since a queued request's flags do not describe the current
dispatch context.

Validate the input length against cryptlen, keep original entry counts
for unmapping and release owned tables and views on completion and
failure. Terminate prepared DMA work before releasing its mappings when
submission fails.

Fixes: ec8f5d8f6f76 ("crypto: qce - Qualcomm crypto engine driver")
Link: https://lore.kernel.org/all/sashiko-outbox-242397@kernel.org/

Signed-off-by: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>

---
Changes in v4:
- Use nonblocking temporary SG and mapped-view allocation.
Changes in v3:
- Initialize source SG metadata and release owned views through sg_table.
---
 drivers/crypto/qce/cipher.h   |  5 ++-
 drivers/crypto/qce/skcipher.c | 71 +++++++++++++++++++++++++++++++++++--------
 2 files changed, 63 insertions(+), 13 deletions(-)

diff --git a/drivers/crypto/qce/cipher.h b/drivers/crypto/qce/cipher.h
index daea07551118d444d2f749588bdfe2ae2c6c553f..575cf3ed457264bf43027954ab4a55c3bc4791da 100644
--- a/drivers/crypto/qce/cipher.h
+++ b/drivers/crypto/qce/cipher.h
@@ -28,7 +28,8 @@ struct qce_cipher_ctx {
  * @result_sg: scatterlist used for result buffer
  * @dst_tbl: destination sg table
  * @dst_sg: destination sg pointer table beginning
- * @src_tbl: source sg table
+ * @src_tbl: owned input table or DMA-only prefix view bounded to cryptlen
+ * @src_view: borrowed or owned prefix of the destination DMA mapping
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
index 14c56f082a0db177075be0402ea6ae7537e1b956..4bc740e1374f976055d6f0b68b309077e1a6b5ee 100644
--- a/drivers/crypto/qce/skcipher.c
+++ b/drivers/crypto/qce/skcipher.c
@@ -25,6 +25,39 @@ MODULE_PARM_DESC(aes_sw_max_len,
 
 static LIST_HEAD(skcipher_algs);
 
+static int qce_skcipher_prepare_src(struct skcipher_request *req)
+{
+	struct qce_cipher_reqctx *rctx = skcipher_request_ctx(req);
+	struct scatterlist *sg;
+	int ret;
+
+	ret = sg_alloc_table(&rctx->src_tbl, rctx->src_nents, GFP_ATOMIC);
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
@@ -52,6 +85,7 @@ static void qce_skcipher_done(void *data)
 	dma_unmap_sg(qce->dma_dev, rctx->dst_sg, rctx->dst_nents, dir_dst);
 
 	sg_free_table(&rctx->dst_tbl);
+	sg_free_table(&rctx->src_tbl);
 
 	error = qce_check_status(qce, &status);
 	if (error < 0)
@@ -72,9 +106,10 @@ qce_skcipher_async_req_handle(struct crypto_async_request *async_req)
 	enum dma_data_direction dir_src, dir_dst;
 	struct scatterlist *sg;
 	bool diff_dst;
-	gfp_t gfp;
 	int dst_nents, src_nents, ret;
 
+	rctx->src_tbl = (struct sg_table){};
+	rctx->src_view = NULL;
 	rctx->iv = req->iv;
 	rctx->ivsize = crypto_skcipher_ivsize(skcipher);
 	rctx->cryptlen = req->cryptlen;
@@ -99,10 +134,7 @@ qce_skcipher_async_req_handle(struct crypto_async_request *async_req)
 
 	rctx->dst_nents += 1;
 
-	gfp = (req->base.flags & CRYPTO_TFM_REQ_MAY_SLEEP) ?
-						GFP_KERNEL : GFP_ATOMIC;
-
-	ret = sg_alloc_table(&rctx->dst_tbl, rctx->dst_nents, gfp);
+	ret = sg_alloc_table(&rctx->dst_tbl, rctx->dst_nents, GFP_ATOMIC);
 	if (ret)
 		return ret;
 
@@ -131,22 +163,35 @@ qce_skcipher_async_req_handle(struct crypto_async_request *async_req)
 	}
 
 	if (diff_dst) {
-		src_nents = dma_map_sg(qce->dma_dev, req->src, rctx->src_nents, dir_src);
+		ret = qce_skcipher_prepare_src(req);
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
+					      req->cryptlen, &rctx->src_view,
+					      &rctx->src_tbl, GFP_ATOMIC);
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
 
 	ret = qce_start_dma(qce, async_req, tmpl->crypto_alg_type);
 	if (ret)
@@ -158,7 +203,9 @@ qce_skcipher_async_req_handle(struct crypto_async_request *async_req)
 	qce_dma_terminate_all(&qce->dma);
 error_unmap_src:
 	if (diff_dst)
-		dma_unmap_sg(qce->dma_dev, req->src, rctx->src_nents, dir_src);
+		dma_unmap_sg(qce->dma_dev, rctx->src_sg, rctx->src_nents, dir_src);
+error_free_src:
+	sg_free_table(&rctx->src_tbl);
 error_unmap_dst:
 	dma_unmap_sg(qce->dma_dev, rctx->dst_sg, rctx->dst_nents, dir_dst);
 error_free:

-- 
2.43.0

