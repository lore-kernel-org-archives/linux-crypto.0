Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796093711;
	b=uvvfiKVd8KCo3kEINlpPIZ2PiEXQUpjQb4LjYRylw82B/UwdviuEV3LjjlrOzuXlaKrk
	 BdTWPSNXbWk7iZf5ISIXyHux0wLnLK/cycAseIwLjZZSw6i+RXxHb6CASuHQqS2oH13z7
	 tPQ1ndz6r0u/0VuIW9IiatPD6/006sPrSZyhjBdf3CegBrDKjFwFTEPxy40AiqP1yDdIU
	 2k1u4zfSNxlGi3ErOEDA3u+F7TnEHsS0a4rphXAy7m997TlzwTPqamTJMudveI/4fzltV
	 I2zgG+UsR/evGpR93My0YlncdqFFpdzfm2CJCz0j6pJEkYzmpLm5H1XRn8I/zqN4rhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796093711;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HO0oKfRCMU8bob73f2Y54pz4EN0wLumbYOIhzPcO3AU=;
	b=tvJi6/dm3LKi/z8lRnJgWwspLByQ6WDpXWV0QeM/JED+dCJWuRhH2cqM91R2uILcOKb7
	 19YQUudyu8334l22fDD2H7EJKM6Ut7td6/eof9r0r2EsafFxDfBG+GXhvJMqM4QtNOp96
	 nwW25bz4EGhgNY7LbmcquvCmxbqHjkziK/nWeBsu0+cClnXz4Bg5EvR+MHw5dpMDYK3sa
	 eqZxe6O1nL2ERFZPgoVbdjsxQmfN9soSh0VCTUaNYaU4jb+p8Ojj41KRS9ID1kuUm+fsb
	 LHSV57FL9OU8fTAUoUnmFYhPAaRLRZKTn7uqCxwYEBu/wGraxxdzzSO0yQGrc9Fh8ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="UwOxFq/9";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bQmAJXw+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A84A606A331
	for <linux-crypto@vger.kernel.org>; Tue,  1 Dec 2026 02:55:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A84A606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UwOxFq/9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bQmAJXw+
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12Kwtn2580270
	for <linux-crypto@vger.kernel.org>; Tue, 1 Dec 2026 02:55:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HO0oKfRCMU8bob73f2Y54pz4EN0wLumbYOIhzPcO3AU=; b=UwOxFq/9psizBvW5
	cr6rqm79wLtzvqhEA6QnSp6UXtWK1VL0V8hQK9Wt4worDrAonm0Z3f/C+lgDm5lB
	6eq7Tu9QeF3bbVaAD/+BB/xXI5efyAU4xfNjkCpuCG4CeHKpgUlR/137mCmmBsKc
	nLKOm+KT6JZOOX5pX+u5E+w4haZveSzdvKWn1kliWhtpL4l96RFZf1Ao3pcPu8Ig
	UAh78PhDOjpHqDxARoDkPKCo8vj7i3JfLYE43Z5IbHrz9co4G2+xyn0SH60a7T1/
	5gTDPcsBcy//XtbOWw1oQvs65PDlzTM6OjoC5B9ZTUBWIw1xNo8UDmP9o2xyABJr
	dLw1cg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9cd3j8hc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Tue, 01 Dec 2026 02:55:09 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b42c3dba96so3594279a91.1
        for <linux-crypto@vger.kernel.org>; Mon, 30 Nov 2026 18:55:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796093708; x=1796698508; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HO0oKfRCMU8bob73f2Y54pz4EN0wLumbYOIhzPcO3AU=;
        b=bQmAJXw+3PEcIkgoybpRRdSHIMJ1iDolvCGjBsHRky+FUPXGS1C3fp6AnqY4aJViEm
         OprJQ2XqlDzrrrIrRU9kYn3YMLCkhW5RO6si89+01Ly0AIgucuysIF+zIhZ1ihJ/yZJi
         q2xYUAzEM+c17nURYVJzHSHUrLxp6dEXg2v9Ia1oervTtRECS94w1RdmKi7EIm53sZUV
         idyhnfM4mQD4AqfSpqaA+dP9n22rWKsUkkmU1TUXijzFB+PwkDCwzKRGX8rkpx2DdCny
         xaozwTYcFDKu7NlWpCT3zM38W2ba/FhrN3clUUgJaYDB1rO80jpoaWsqoWGviRjodNkS
         VzEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796093708; x=1796698508;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HO0oKfRCMU8bob73f2Y54pz4EN0wLumbYOIhzPcO3AU=;
        b=f30u24SvKNW9ZDZOsvWvIqxBuagndxQtD0awrBNO6IfNKUDL4IO9spoBaCUzBpKbvB
         fggbxnTnN8Ll5OHPEBRXJT7ywopFlXEmzb7fewYB4rrj3AmLRhX5cf/8xuVaL8u6AU5q
         TpbSLLVa6iajsSRXEBcguasK3MvtfSEq67PIhGuDjo99j7I48/pigozUfFJKMj54g5pf
         tUk+OyntuC+ByF1+0zuhrmlod8vN5REDx+FzPD/R5cZroU4fvWuS6lb4d/37JNRocj38
         /0ppPnvfS+WsSqNvE/FmTOl3xl12vha1CO+d2xVgQ274izwN4uwjPwQJlhWip/FWf6gy
         VuYQ==
X-Forwarded-Encrypted: i=1; AL+hErH2XkIGenK4QngDZ36ig0wdEvR8jDqY1oiFGRvL1TKDIyj0sOtSzcqrXWxZfD4z1GtDzqbsrqbQrT0bVHI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/kk7EQOhbmGuI/Ep0/VlrQZI7xGh+mSOlNJtFUlWjax99sL54V
	MkEk6d2bpMd38bSTx7+Wab0dz9JNaz61GDR8bBgHBdTLRbQY6Y6OGc8eCNYadrJQ6HdjSRXM2qc
	g77DDZY4jIWNboeyhVfFMN/JecuXG2HNU6m5nd6eibaXdiC/mDkRjF9Jz7PcgFZzqK16w9Zap/u
	ZxwA==
X-Gm-Gg: AZFdTZege5gfzhWKdnMof4z53lK0V6hEKwJqWaBiV1NUo621gR4mx4Ga4mAIzg9yu0u
	F/I5af8mHmPEHisrNWuCAcFwLq9IhaAbVwMbF97fVhTIZ4vGMJqsB6Fp3a2YzjNKx0y/HU4tbfu
	ExuIzSe2YJGgpELSKAc9y9E8k0O1n2LLkISb1D7ou9TcMyQIrKIDoOSfkXeua39HD5mOf1C5TY7
	lM/3EEpE5JBP0RuSdYYmQSxrguP1U/iYQrQ08TnSDm2+r6engjXlISS+Zms3CTbCsERVgkzJQvx
	acCAWDQWGsB8nsM7LPYQ80DSqb2PZ6NgNef11SeDJvbFinOizpjdYT0S5j//7LeSl1jb88RQoxk
	K+mAzYiFjsHu8GgV6hLm0YJ9MuwqpTNOSNuyJzGz5uVTKtxrwP0m9/FV6hFklpedO5ff0lmJXzN
	kUzdnmSNKAgIZ5AkK/5CEaOovT8qLzBtV8fgNsSp6+sBg/Cac=
X-Received: by 2002:a17:90b:4e84:b0:3b5:35eb:5e98 with SMTP id 98e67ed59e1d1-3b535eb5fe7mr14855033a91.6.1796093708131;
        Mon, 30 Nov 2026 18:55:08 -0800 (PST)
X-Received: by 2002:a17:90b:4e84:b0:3b5:35eb:5e98 with SMTP id 98e67ed59e1d1-3b535eb5fe7mr14854999a91.6.1796093707588;
        Mon, 30 Nov 2026 18:55:07 -0800 (PST)
Received: from cse-cd04-lnx.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d639fdsm58249565a91.10.2026.11.30.18.55.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:55:07 -0800 (PST)
From: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 10:54:50 +0800
Subject: [PATCH 1/4] crypto: qce - Bound AEAD input DMA to the programmed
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
Message-Id: <20261201-codex-qce-dma-bounds-upstream-20261201-v1-1-c15d01b45bce@oss.qualcomm.com>
References: <20261201-codex-qce-dma-bounds-upstream-20261201-v1-0-c15d01b45bce@oss.qualcomm.com>
In-Reply-To: <20261201-codex-qce-dma-bounds-upstream-20261201-v1-0-c15d01b45bce@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>
Cc: linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        Wenjia Zhang <wenjz@qti.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796093702; l=7518;
 i=wenjia.zhang@oss.qualcomm.com; s=20250717; h=from:subject:message-id;
 bh=BpjGZfRtQL38iMyqkbD44xrsrXzTKz3KNDVbOrH7xb8=;
 b=jq6OMLpNooHlYdlW5Vylb00o6H6enj2aQ9ktSOfg+CcmKkAbg1sJJHhPsmkDqlOK7KMQ6ZjUN
 Id05y5cXmXcCyYjtVk9xr8xF4mRCv205jtEiRHQxEztDq0Qkxiz8V7b
X-Developer-Key: i=wenjia.zhang@oss.qualcomm.com; a=ed25519;
 pk=Of53/+6KgVgPh1R/xUMTbXVCnBiHTmHby8ySh2ShLtw=
X-Proofpoint-ORIG-GUID: HYVP6BgF9QDs7FfZcWSSP4Jd2V3t-GFO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAxMCBTYWx0ZWRfX3FUhFcKfsyfm
 0ibHovj6/JxxVRnuXov1Vg79trdOldXBNVI345PLqxltaQXhSHTHt1s7jf8Ox5qwI0vQyy+4VS/
 AbBwRpN3uphUQ680S7yvbFCyrMcsUsOa5REgVA7UxgxROhh7agj6Sz2AGQ8Mn+KO10ZXOAejl8y
 zK3hqt6KHsOlDMZXvieAbz8LOkMY5buiAMpKMhC9Cz7AQdREmQ8n8qLxPYA7oqeRIaZC+D1vLi5
 dkYl56kiqiwXCGcwUF836x1wLDawkgnllyZSbrV7ArP54WEoM8f1/Ocaizzse9Bz1PVVdRCCRi/
 goxWePSROci4vih8UM1v/eojwZyU+XNCIJsq3pxvwowJEX4aHXhPJER5lwut8FVELuluGxwgjeK
 HQOMIwEmDF6zAYvu9ejNEp726dSOvotTKr3qB4DiXptDgXghwhSMfuFta6k7yBcxRa25MqxIBB6
 eT8eC7SxWJwH7uBgz9w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAxMCBTYWx0ZWRfX8tfprxTb6YIK
 jNjd/maPRMZpf8jrYTttuaaxjT6PSloNZqmQN5fRZnib0ewmRlqDqf+GuBDDj9NCDE4NbP2ID74
 dLbgStVf3obD1iASKeOvBXM0jK7QmCc=
X-Proofpoint-GUID: HYVP6BgF9QDs7FfZcWSSP4Jd2V3t-GFO
X-Authority-Analysis: v=2.4 cv=HIhWhYtv c=1 sm=1 tr=0 ts=6b0e370d cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=GTk5lp7GD9b6k9By524A:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010010

From: Wenjia Zhang <wenjz@qti.qualcomm.com>

An AEAD source scatterlist can contain bytes beyond the input segment,
such as space reserved for an output authentication tag.
sg_nents_for_len() counts the entries covering a length but does not
shorten the final entry. Mapping the original list can therefore pass
those trailing bytes to BAM, exceeding the programmed crypto segment and
causing transfer errors or timeouts.

Build a bounded source table for separately mapped input lists,
referencing the original pages and limiting the final entry to the
required length. Validate the total mapped input length against the
configured segment. Include the authentication tag for CCM decryption,
where hardware consumes it, but exclude it for authenc decryption, where
software verifies it.

Handle the zero return from dma_map_sg() as a mapping failure and
release the allocated scatterlist tables on completion and preparation
or submission errors.

Signed-off-by: Wenjia Zhang <wenjz@qti.qualcomm.com>
---
 drivers/crypto/qce/aead.c | 117 +++++++++++++++++++++++++++++++---------------
 1 file changed, 79 insertions(+), 38 deletions(-)

diff --git a/drivers/crypto/qce/aead.c b/drivers/crypto/qce/aead.c
index 2065c46162c217484016021bbe3ee2f2db082e65..793913b33da6fc01f96a1e7612807f5e5d413439 100644
--- a/drivers/crypto/qce/aead.c
+++ b/drivers/crypto/qce/aead.c
@@ -48,18 +48,8 @@ static void qce_aead_done(void *data)
 
 	dma_unmap_sg(qce->dma_dev, rctx->dst_sg, rctx->dst_nents, dir_dst);
 
-	if (IS_CCM(rctx->flags)) {
-		if (req->assoclen) {
-			sg_free_table(&rctx->src_tbl);
-			if (diff_dst)
-				sg_free_table(&rctx->dst_tbl);
-		} else {
-			if (!(IS_DECRYPT(rctx->flags) && !diff_dst))
-				sg_free_table(&rctx->dst_tbl);
-		}
-	} else {
-		sg_free_table(&rctx->dst_tbl);
-	}
+	sg_free_table(&rctx->src_tbl);
+	sg_free_table(&rctx->dst_tbl);
 
 	error = qce_check_status(qce, &status);
 	if (error < 0 && (error != -EBADMSG))
@@ -291,11 +281,40 @@ qce_aead_ccm_prepare_buf_assoclen(struct aead_request *req)
 	return ret;
 }
 
+static int qce_aead_prepare_src_buf(struct aead_request *req,
+				    unsigned int len)
+{
+	struct qce_aead_reqctx *rctx = aead_request_ctx_dma(req);
+	struct scatterlist *sg;
+	gfp_t gfp;
+	int ret;
+
+	rctx->src_nents = sg_nents_for_len(req->src, len);
+	if (rctx->src_nents < 0)
+		return rctx->src_nents;
+
+	gfp = (req->base.flags & CRYPTO_TFM_REQ_MAY_SLEEP) ?
+		GFP_KERNEL : GFP_ATOMIC;
+	ret = sg_alloc_table(&rctx->src_tbl, rctx->src_nents, gfp);
+	if (ret)
+		return ret;
+
+	/* The last entry may include tag space or unrelated trailing bytes. */
+	sg = qce_sgtable_add(&rctx->src_tbl, req->src, len);
+	if (IS_ERR(sg)) {
+		ret = PTR_ERR(sg);
+		sg_free_table(&rctx->src_tbl);
+		return ret;
+	}
+	sg_mark_end(sg);
+	rctx->src_sg = rctx->src_tbl.sgl;
+
+	return 0;
+}
+
 static int qce_aead_prepare_buf(struct aead_request *req)
 {
 	struct qce_aead_reqctx *rctx = aead_request_ctx_dma(req);
-	struct qce_alg_template *tmpl = to_aead_tmpl(crypto_aead_reqtfm(req));
-	struct qce_device *qce = tmpl->qce;
 	struct scatterlist *sg;
 	bool diff_dst = (req->src != req->dst) ? true : false;
 	unsigned int totallen;
@@ -305,17 +324,11 @@ static int qce_aead_prepare_buf(struct aead_request *req)
 	sg = qce_aead_prepare_dst_buf(req);
 	if (IS_ERR(sg))
 		return PTR_ERR(sg);
-	if (diff_dst) {
-		rctx->src_nents = sg_nents_for_len(req->src, totallen);
-		if (rctx->src_nents < 0) {
-			dev_err(qce->dev, "Invalid numbers of src SG.\n");
-			return -EINVAL;
-		}
-		rctx->src_sg = req->src;
-	} else {
-		rctx->src_nents = rctx->dst_nents - 1;
-		rctx->src_sg = rctx->dst_sg;
-	}
+	if (diff_dst)
+		return qce_aead_prepare_src_buf(req, totallen);
+
+	rctx->src_nents = rctx->dst_nents - 1;
+	rctx->src_sg = rctx->dst_sg;
 	return 0;
 }
 
@@ -327,6 +340,7 @@ static int qce_aead_ccm_prepare_buf(struct aead_request *req)
 	struct scatterlist *sg;
 	bool diff_dst = (req->src != req->dst) ? true : false;
 	unsigned int cryptlen;
+	int ret;
 
 	if (rctx->assoclen)
 		return qce_aead_ccm_prepare_buf_assoclen(req);
@@ -336,8 +350,9 @@ static int qce_aead_ccm_prepare_buf(struct aead_request *req)
 
 	cryptlen = rctx->cryptlen + ctx->authsize;
 	if (diff_dst) {
-		rctx->src_nents = sg_nents_for_len(req->src, cryptlen);
-		rctx->src_sg = req->src;
+		ret = qce_aead_prepare_src_buf(req, cryptlen);
+		if (ret)
+			return ret;
 		sg = qce_aead_prepare_dst_buf(req);
 		if (IS_ERR(sg))
 			return PTR_ERR(sg);
@@ -397,6 +412,30 @@ static int qce_aead_create_ccm_nonce(struct qce_aead_reqctx *rctx, struct qce_ae
 	return 0;
 }
 
+static int qce_aead_check_input(struct aead_request *req, int mapped_nents)
+{
+	struct qce_aead_reqctx *rctx = aead_request_ctx_dma(req);
+	struct qce_aead_ctx *ctx = crypto_aead_ctx(crypto_aead_reqtfm(req));
+	struct scatterlist *sg;
+	u64 dma_len = 0;
+	unsigned int expected = rctx->cryptlen + rctx->assoclen;
+	int nents, i, ret;
+
+	/* CCM decrypt consumes the tag; authenc verifies it in software. */
+	if (IS_CCM(rctx->flags) && IS_DECRYPT(rctx->flags))
+		expected += ctx->authsize;
+
+	nents = sg_nents_for_len(req->src, req->assoclen + req->cryptlen);
+	if (nents < 0)
+		return nents;
+	for_each_sg(rctx->src_sg, sg, mapped_nents, i)
+		dma_len += sg_dma_len(sg);
+
+	ret = dma_len == expected ? 0 : -EINVAL;
+
+	return ret;
+}
+
 static int
 qce_aead_async_req_handle(struct crypto_async_request *async_req)
 {
@@ -410,6 +449,9 @@ qce_aead_async_req_handle(struct crypto_async_request *async_req)
 	bool diff_dst;
 	int dst_nents, src_nents, ret;
 
+	rctx->src_tbl.sgl = NULL;
+	rctx->dst_tbl.sgl = NULL;
+
 	if (IS_CCM_RFC4309(rctx->flags)) {
 		memset(rctx->ccm_rfc4309_iv, 0, QCE_MAX_IV_SIZE);
 		rctx->ccm_rfc4309_iv[0] = 3;
@@ -441,7 +483,7 @@ qce_aead_async_req_handle(struct crypto_async_request *async_req)
 		ret = qce_aead_prepare_buf(req);
 
 	if (ret)
-		return ret;
+		goto error_free;
 	dst_nents = dma_map_sg(qce->dma_dev, rctx->dst_sg, rctx->dst_nents, dir_dst);
 	if (!dst_nents) {
 		ret = -EIO;
@@ -450,8 +492,8 @@ qce_aead_async_req_handle(struct crypto_async_request *async_req)
 
 	if (diff_dst) {
 		src_nents = dma_map_sg(qce->dma_dev, rctx->src_sg, rctx->src_nents, dir_src);
-		if (src_nents < 0) {
-			ret = src_nents;
+		if (!src_nents) {
+			ret = -EIO;
 			goto error_unmap_dst;
 		}
 	} else {
@@ -461,6 +503,10 @@ qce_aead_async_req_handle(struct crypto_async_request *async_req)
 			src_nents = dst_nents - 1;
 	}
 
+	ret = qce_aead_check_input(req, src_nents);
+	if (ret)
+		goto error_unmap_src;
+
 	ret = qce_dma_prep_sgs(&qce->dma, rctx->src_sg, src_nents, rctx->dst_sg, dst_nents,
 			       qce_aead_done, async_req);
 	if (ret)
@@ -478,17 +524,12 @@ qce_aead_async_req_handle(struct crypto_async_request *async_req)
 	qce_dma_terminate_all(&qce->dma);
 error_unmap_src:
 	if (diff_dst)
-		dma_unmap_sg(qce->dma_dev, req->src, rctx->src_nents, dir_src);
+		dma_unmap_sg(qce->dma_dev, rctx->src_sg, rctx->src_nents, dir_src);
 error_unmap_dst:
 	dma_unmap_sg(qce->dma_dev, rctx->dst_sg, rctx->dst_nents, dir_dst);
 error_free:
-	if (IS_CCM(rctx->flags) && rctx->assoclen) {
-		sg_free_table(&rctx->src_tbl);
-		if (diff_dst)
-			sg_free_table(&rctx->dst_tbl);
-	} else {
-		sg_free_table(&rctx->dst_tbl);
-	}
+	sg_free_table(&rctx->src_tbl);
+	sg_free_table(&rctx->dst_tbl);
 	return ret;
 }
 

-- 
2.43.0

