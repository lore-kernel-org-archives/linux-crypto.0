Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797296541;
	b=DlN0HKykGu5xFaCTAQr49NP4yzg0X1XvbFYzw1glEtxFlqvj5aRw89AyBbyCejlkJEjp
	 FB7DjP1hUxW023/XL0yr7nZLPD4Oo7iDN92qM/OxnmCOmOC8F6ewVhqjTej+GURgddvQY
	 AHuoAYd8eDqCzpPngmcNUl7WnXFblNLbMlimVINMqqs7KoC5qxXkx+L16Pts7KbxLQv0s
	 hysuzC79eqfWun7GgCVLbwDuhenATTSwMe/xT34QTy0dI6qGhVNlZPFIB30FP9Ud/0v8o
	 04vkFAKJWbubiOWa//XCCu2WnG6HMwOePtC0lwNDMPn2F8dM36ALnaVrckSW5KxyTKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797296541;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4aduMKoxYLoi+nKVJ6qOXiZrHUeq4WvHmMyPDFdoUJc=;
	b=kd4B1fa686KTDs/fjAI7+OpVrvZfrD50aRgd5YumQQtIv4GnMqahr7LvciLS2SbLFUed
	 6yxTC6HKR49LmbUTyPGYroZyyI4zS4xee0hDrIv3zXVPK2CQnPUuCPjQJQjz2Y9iX1gf6
	 Zwtoy/Ok+9OWiHbh1Gjms3UDY1tZBDprhJqdgqN/FamTDnPWGvinb1VeaniFNrRd0Mmhy
	 fnS2jvkl0pN+JH5pD1lASzQKKE3x68MBsGQ4dPJohXcWIyeEh7cYWSilDH+unVnslZuaX
	 SCMp50V9+u939EIvNYwHkmeJdAsYGR1LB/aAA2y7qRLhw8+yu75m6FVAj3qlhfRtKkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XQjb8BOr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ao33wz8+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDB80606A331
	for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 01:02:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDB80606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XQjb8BOr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ao33wz8+
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEN6rR72216217
	for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 01:02:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4aduMKoxYLoi+nKVJ6qOXiZrHUeq4WvHmMyPDFdoUJc=; b=XQjb8BOrwuOBiufg
	3EFqLtiMexMJRzsxTDPAM9hksG8YHDaO5VJFL6+RftlTP24y44CZZac417OyrPp3
	lickJ8aWlGkt51CSHl4y9PwlfymfoIQmZ02XrkBnyoRFrL2jvn5vOH1I8BTQ/zV3
	+r+cldmACLEHGKoTrs94ki1k5s/nSn28grcHKcjbRDuhykBYG9D2ATmj3UK7sBXk
	dW+EypBA1LUgwx1qoqgfaUQsOecxvMIaFW/xIebgK1HT9YCgJ434Y7cIdj8U5QD0
	6LxgPBXgBtEix7Yqaa6GDjb3E+VMjG/hNAhIaC+O7W/ukENQ5AR0lo0LyW0xk32o
	zKldMA==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5s8nq3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 01:02:18 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e2c860dbd2so396157b3a.1
        for <linux-crypto@vger.kernel.org>; Mon, 14 Dec 2026 17:02:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797296538; x=1797901338; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4aduMKoxYLoi+nKVJ6qOXiZrHUeq4WvHmMyPDFdoUJc=;
        b=Ao33wz8+8gE65zQyI16sdHJ7o5FCvlG0MOzmjMqJfF3il5CB1jYoEmm8Gav8R6DRQf
         IvFsdEzND3Cl4lq3YlsqCXdUscW7lmOxtSo6UUTGMpPMVam05TiKmDxFZv4HeIJwjsAY
         9Z/lv2SOy/Y/9sejH+SwK/nn+2jJ8G0vY9E1yUjy03dWIvqDudmaIzSnqEMlmdv95l9W
         uPlrmKPG7vLvIC8K6+3ps4u1phMxsK5mzasnoultVIggkmtsnd5kyyNSS9vKxSnDU9zq
         txuRgyJO78CLfGNxud/eb0sMKPfwJXy1C0ewbEiLl7P2LU504VrTjKtitK3ktowco0OL
         PmCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797296538; x=1797901338;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4aduMKoxYLoi+nKVJ6qOXiZrHUeq4WvHmMyPDFdoUJc=;
        b=rhniXHVt7QrNheSCx//cu+UkG8TpsmH1UYOeIH5f/ASTIP0t5022oLHrydq7jPjHaZ
         eF8vGM/AmMMSW3kmfepkFiCLIlsMe4V11mTqBgjBpmgVwJcz8PZYv/r61YZ12CnGps3h
         rXNCb2GbWCItUifRvOcu1D+X1zRfuxvf/DAEFFsS05UiNRxXT3Xt/cs7WM4C3bp72+dj
         cv+L2jOzEj6wxareNqMZztGWTI3LFhwgbKTjP9+SmMBWTallgBTU685TXTr5RyojXrPd
         /WLyOhGFrcNroN5g9bgUOrGuTaEugPP+BG1nQ77UbgMHqpMDXFua2bG6K9kEVUnVM9fv
         Z3ZQ==
X-Forwarded-Encrypted: i=1; AL+hErGmzktMxyih84uQUjTaBf1YKbjc/szerkT46FmjR1RwJGScRqGrBmwhRMMj3fs0z0O4tXXPkQ77MXxR0mM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJdq2tyVG092tF7TznIGYWGLleaaTClJW8MedHCy8xE7Ky1AZ5
	zOSBeoCpRVEC3kpez2UZjVev84gbvWgimt8wS7JEprjSQOQNroxA5QmNK6b250sF2DtHCBgTh/a
	sQ9vL9uCHlBfBsH1QVqlzWgt2OHz6cRJhBrQfGTCpc73FA9j7hL1CgHsfFDTZHvxNbb4=
X-Gm-Gg: AZFdTZfsX4R4JDCbFhk+xFHdoLA5czNR/Spoy6AJukodQyriKeRNCq0aG0bQBQy0boO
	yY31NU/hZj9yCkQyHnMYptxRxuOoPhudqyFEAkiKhQ8c25iEI/XoGGPf8pnSpy0ovyblToyO0Te
	e4HUrlI6yaUPSVMk+sQgujBsUSaBsjZ1W3QIrBKPoGSCCa3jUNZsIEwU5v06YybTHWy4vQBvOOY
	qLOl7tpqL6RUnKOChEycmGRnGhKrShz9Kplp1ef4yHtg7BzhECdQY/i/nVwOQLfSjPDmaiMhw2x
	A3BvoXqUaMHjMNraK3nuuXXsUivuoEVyDds6aYL0TeXJ4Kpu8FclCp/W/pKV/82ncNIKH8L0vHY
	AnMgDIthBFxWsLXDIG+G/kmuyFV/17kcakJ9UbFf4mHByGr+1yvIYOlsf36d8uhpz9+w9dd0XXh
	GeVlZPIuTPwAA3kQIEgZ/SrhQ+fwq0/qroWwtKIN1YPimZtl6atw==
X-Received: by 2002:a05:6a00:4654:b0:8df:afad:1106 with SMTP id d2e1a72fcca58-8ef3def252cmr418218b3a.45.1797296537513;
        Mon, 14 Dec 2026 17:02:17 -0800 (PST)
X-Received: by 2002:a05:6a00:4654:b0:8df:afad:1106 with SMTP id d2e1a72fcca58-8ef3def252cmr418187b3a.45.1797296536943;
        Mon, 14 Dec 2026 17:02:16 -0800 (PST)
Received: from cse-cd04-lnx.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703c94sm89409b3a.15.2026.12.14.17.02.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 17:02:16 -0800 (PST)
From: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 09:01:25 +0800
Subject: [PATCH v3 9/9] crypto: qce: Bound skcipher input DMA to cryptlen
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
Message-Id: <20261215-codex-qce-dma-bounds-upstream-20261201-v3-9-fba1486dbf2c@oss.qualcomm.com>
References: <20261215-codex-qce-dma-bounds-upstream-20261201-v3-0-fba1486dbf2c@oss.qualcomm.com>
In-Reply-To: <20261215-codex-qce-dma-bounds-upstream-20261201-v3-0-fba1486dbf2c@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797296500; l=5777;
 i=wenjia.zhang@oss.qualcomm.com; s=20250717; h=from:subject:message-id;
 bh=5+RBlvdqIKwqqk6+bXI2FgIPdeoolszipyBIg7JkTow=;
 b=MezbXgZNSzIhiAniNXcj3LF/jT3OjDYcR2spNE+mAcrU7ukYBueRILTwiqyVk4g3xotm9IXK+
 XS2jD/f+FFYDjX33AoKnE0WZPUNJaCbbiAfk4XLITQRuYn9bgPKXaS7
X-Developer-Key: i=wenjia.zhang@oss.qualcomm.com; a=ed25519;
 pk=Of53/+6KgVgPh1R/xUMTbXVCnBiHTmHby8ySh2ShLtw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAwMyBTYWx0ZWRfX5tgvurg1qFi6
 tKeZAbxeM+ZDCZJ9Dd+sdAJKJ0oihJjVt4bfTMEwzNpo9GBeqeIjeYyIHzGLu4O8fE19INJXzum
 BGInZTOicBu4vyyQid1wyI9GfmaVO6k=
X-Proofpoint-GUID: FULwd_js5oa-bVdB4FNyvv2o2rOwqru_
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b20919a cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=PbpIM7zDZevJJYecqicA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-ORIG-GUID: FULwd_js5oa-bVdB4FNyvv2o2rOwqru_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAwMyBTYWx0ZWRfXwAe1iWUBR+ED
 w5gfuGInESmy9HPjC0XjMhClcXUB+mmsKf25lJLL22YdQsxT7gXZRQZik2w5P8G1XwmSxyGtCnm
 22l3OoDwW4RDlQwNkGVo3OQije/me4OMABi35P5r+XNuNBsfsYiaNTgMg2+kwMAEkTHq9ADJRC7
 fN/jxhFna8x2WLoSEgYAEKD+3XETJBo6NKPWFZ4K3u73itjqLVBqaBHpz1U++H2pIfskXy0hosL
 QVQsGwE6ylV1B5ydDiUOKx5d4O9p4Jp/Pe37qnqf1oLN8DL1d8kItc4rXAH0hYCLIYM9qrVeYvX
 yxQGdjdOYuHokxkFzO1CN2NuDP2azJs0dfMFfWF9KmEN89hLEko/1/ETB8HqlqS2M+G66kQwG8f
 EIqb5FbPEicxSpfiiSk4MhuR0ilxeWEesrhIFC81XaqRREoQIkFYj/yF6Z/2Yk/S1F8WkZBZFLp
 ia0mRtBkmiC5PwGeDhQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150003

sg_nents_for_len() counts entries covering cryptlen but does not shorten
the final entry. Mapping a separate source list in full can therefore
send trailing bytes beyond the programmed cipher segment to BAM and
prevent completion. In-place input also needs to exclude the output
result buffer, even when DMA mapping merges it with the payload.

Build a bounded source table for separate mappings and use a mapped
prefix view for in-place requests. Validate the input length against
cryptlen, keep original entry counts for unmapping and release owned
tables and views on completion and failure. Terminate prepared DMA work
before releasing its mappings when submission fails.

Fixes: ec8f5d8f6f76 ("crypto: qce - Qualcomm crypto engine driver")
Link: https://lore.kernel.org/all/sashiko-outbox-242397@kernel.org/

Signed-off-by: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>

---
Changes in v3:
- Initialize source SG metadata and release owned views through
  sg_table.
---
 drivers/crypto/qce/cipher.h   |  5 +++-
 drivers/crypto/qce/skcipher.c | 65 ++++++++++++++++++++++++++++++++++++++-----
 2 files changed, 62 insertions(+), 8 deletions(-)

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
index 14c56f082a0db177075be0402ea6ae7537e1b956..61dfc65e5e34ab3a6f84fb02b8a56f8eef441c2c 100644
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
@@ -52,6 +85,7 @@ static void qce_skcipher_done(void *data)
 	dma_unmap_sg(qce->dma_dev, rctx->dst_sg, rctx->dst_nents, dir_dst);
 
 	sg_free_table(&rctx->dst_tbl);
+	sg_free_table(&rctx->src_tbl);
 
 	error = qce_check_status(qce, &status);
 	if (error < 0)
@@ -75,6 +109,8 @@ qce_skcipher_async_req_handle(struct crypto_async_request *async_req)
 	gfp_t gfp;
 	int dst_nents, src_nents, ret;
 
+	rctx->src_tbl = (struct sg_table){};
+	rctx->src_view = NULL;
 	rctx->iv = req->iv;
 	rctx->ivsize = crypto_skcipher_ivsize(skcipher);
 	rctx->cryptlen = req->cryptlen;
@@ -131,22 +167,35 @@ qce_skcipher_async_req_handle(struct crypto_async_request *async_req)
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
+					      req->cryptlen, &rctx->src_view,
+					      &rctx->src_tbl, gfp);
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
@@ -158,7 +207,9 @@ qce_skcipher_async_req_handle(struct crypto_async_request *async_req)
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

