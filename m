Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796093717;
	b=Gpld4CYoTudrACL5gAOSt2wmr4kWlHLkVbgo6MGh0l9SFZP/ZFcaUqeS8f9GSzTQrAll
	 VIDdE5jOlMc9j0i4F2iiDdnDfycBRP9+RmcUI7uP3W2Op4vcpnz2pQBSCS/otXkq9/foY
	 BRMq/pyzjkNitUt5x7FRfwVrRKGu6IYmFgjuwL/1DppA0ZUTH7I1FBx8S9d67o6+Knzxw
	 nWNMhvQT/1L+9jPpXjzyZsr/5tYXMHnUHaANSNSy7u9WuV+joUoBMYYfk7MyZijNmAG3P
	 aKTvpo+XRoZhSyUYuuWVl9tfVTJcVvdns6Au4J1RHeGmJk+CL1o5W+/x9+ElYU/zihg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796093717;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DMP49lS7s5CAKI8/3YB2GZyo+ylB/AReyLEfgylaC20=;
	b=OdnR5bm+JM39zaAx9aHooN2i8X1b4V6KoXBiDlGLh0MNkvtA53kEnN9Xooqo+s5U4XsU
	 s6Woff2x56tUI/Nts6uMtKP0lazsD5rD3ufOBDrJ9+0rQ4R2VfPE7YHIgrTjMomgnF/V/
	 3mogesycHjhtygfTQc8/12aowsuPALlrstxGb5Whg0InBkvS82KAVdANRRf5F/ZsBXYQ0
	 W2YL+eFA5S+Ta4O5f1Um47ElN/JSiv7ogAvIoAqgtbwUjJjCFIHVUXWXXP8YXWZbd/tOH
	 wYOBpiSdNpOmCXSyNQepE2x/+dNAiUQtHCw3sCBYoUNvzKUq84TzZH0e4MYvulWwR4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pxHMi88R;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BQiLQZ8I;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46145606A327
	for <linux-crypto@vger.kernel.org>; Tue,  1 Dec 2026 02:55:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46145606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pxHMi88R;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BQiLQZ8I
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12LIMv2785671
	for <linux-crypto@vger.kernel.org>; Tue, 1 Dec 2026 02:55:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DMP49lS7s5CAKI8/3YB2GZyo+ylB/AReyLEfgylaC20=; b=pxHMi88RkcjdJTla
	8F6h3gG099Dgihh8hURcNUf259/Xe7GQxtOJtGPGA78s8nVv9PwZ1vwtDNWnTcIA
	nO1+5c3QBi00xZg7rRtPLNi0r6aIqqolCWADwk+aeleENnSuJ1EONNCwFLdr0+X9
	rOKCNQ+vDE/vlxiCt4kz8TFvFEA05jRZA1AYQanmdZcc0rZjcZasRKl3/Ug3E/1s
	tBHQJy76Jzh4AtsjiUfmYe2tA2d2Fik/8ZeOmQzbdENuyL/PVsPCgCfTrkrvYA6G
	h6wUnD2gAQOyvLUwiFQl+8gxGBLXydR6FvjSUvNPWVYanqRcw9VdkM6s2dPSpyaP
	RaY7vQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9enx1j1s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Tue, 01 Dec 2026 02:55:16 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b3a74ee77fso7299820a91.0
        for <linux-crypto@vger.kernel.org>; Mon, 30 Nov 2026 18:55:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796093716; x=1796698516; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DMP49lS7s5CAKI8/3YB2GZyo+ylB/AReyLEfgylaC20=;
        b=BQiLQZ8IyacQl6LEq4/vrPJ81UeF9jISitY5haqtM5T/5n5STo+4+bQsGDJmfhwxSU
         iYqyGpvRVqNSG/whOl+/fUEKRdxCqnWun+uSqAPMOtFgpGbfY2xjaSrnq1oYXsNox7Fb
         GtrB4/69OXbFJxuluyE1rr4dPdHSMa94SejOr1j7znZsfUYB32QLc2uF6EmHSqwBvZD3
         GZuvciAiFvbwykRn0g1SlgJUys2PBK6lzEqiVXzNkY3SPKqyKqP2keqZNcNlEY0GbMOD
         Yvtl0ZS7xl1xJK9z5jSpgSMuQeaww7GYIRdflxKa27uaBu1FX6fZW8s6ITfUjGVKymQL
         jByA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796093716; x=1796698516;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DMP49lS7s5CAKI8/3YB2GZyo+ylB/AReyLEfgylaC20=;
        b=j4IS2kzm96nc9shAFJ/+9PuaecMvW/PpXB18TTpq96KeDARSU+fLOq5FF75VlUyz7u
         jXlsloos6F10qmHXpUOoweeRaWVy0UqbHX3daVXlvx7V/OWiGBeIIiksE//Ynknqetx3
         oYF+rvtP4ERhGTq3ywUVOhCUcvnOSMIC7T2DRbYzDM5TalCc09S1eG/TcvFZMv7rYKzt
         vuvPSUjeVbudTvgsOGZsJFmOZ6rVHCsjORfJfAhmVX3RNxt6ZgG4flQZVuC1ohx4jeht
         ksTn2Z5GVyaprk6T0Tl989KWYnFjC83pKK7p4E1bKyJcQ22zpT++ssrvsnOYqKSTF70D
         dE/w==
X-Forwarded-Encrypted: i=1; AL+hErEGwAyao8lPDTH1REOQ8QAE/QTlkeXwz0aEz795U+nEsDK96LJQnCxbXYJN9IxjAy0G1ornfx/9d3Ip9oE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9GNG+2BMiF++XDmADCN6I4hF+yUnIxyp/DIMNwZVgqNTltmgPn
	6jYu7uvkfeT9K+TRs/vHSWYEZ+pnsN5SCg4Ky7evEzf+FYNffWuol9QyDVjY+yDllnl3BktPeCo
	ebugH0hURi/0T1QmOGqkwSRnTFYe98Ou5Jlqe+F0kULwVhOF4JK5hJfhFKLXChexLOEtnwPhF+8
	Q1Aw==
X-Gm-Gg: AZFdTZevbzOxTWIr65E/akaWuPc0vK8yf7bpK+VL0il/s1GzrWvwUnokZU3y16JMus/
	CLzSyN76sGi42Sr0kVVgKbUD4LsbD0BxA4hSPn94XIKz5ASt60Fp6tpdLkcExbkMw5xIyiXFZ+W
	Hu9GKXeKwg+n1S6BxWFjX67zuyb6Xulyr6VDrO6jzT4mcKx5mwhpZbzVrcrp4QD7g9S827MkrXY
	ZwLsk+4FcBvP5+rG8gzR8FlhqQbKlBcmCtIGEn7teYY8k9TpBJb6JPMSsOLSVVSQwW7zn6QXAXw
	pSZX/MXHvQjqwdms+8epf877gn0z5SS8zARNN5j/Lcrriq9sRCJCGDlNXOFL6gw4m1fL/VnLWxQ
	oiNTO05w0z/Yi55Qls+rtXODEIXaWzhH4s+6Bt10CTUdOE1rISB9waxAr89zzSYYL3K3+NrNaIB
	a1kx6rTze1lULSFqr2JFxZzF7p8S2cX1hHzpcEWf7mbKcbBcI=
X-Received: by 2002:a17:90b:534b:b0:3b5:32db:12b with SMTP id 98e67ed59e1d1-3b532db04c4mr14330038a91.22.1796093715622;
        Mon, 30 Nov 2026 18:55:15 -0800 (PST)
X-Received: by 2002:a17:90b:534b:b0:3b5:32db:12b with SMTP id 98e67ed59e1d1-3b532db04c4mr14330022a91.22.1796093715119;
        Mon, 30 Nov 2026 18:55:15 -0800 (PST)
Received: from cse-cd04-lnx.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d639fdsm58249565a91.10.2026.11.30.18.55.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:55:14 -0800 (PST)
From: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 10:54:53 +0800
Subject: [PATCH 4/4] crypto: qce - Bound skcipher input DMA to cryptlen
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
Message-Id: <20261201-codex-qce-dma-bounds-upstream-20261201-v1-4-c15d01b45bce@oss.qualcomm.com>
References: <20261201-codex-qce-dma-bounds-upstream-20261201-v1-0-c15d01b45bce@oss.qualcomm.com>
In-Reply-To: <20261201-codex-qce-dma-bounds-upstream-20261201-v1-0-c15d01b45bce@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>
Cc: linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        Wenjia Zhang <wenjz@qti.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796093703; l=5029;
 i=wenjia.zhang@oss.qualcomm.com; s=20250717; h=from:subject:message-id;
 bh=RKqOuoD/SXqCPfBOQ3mdgYkgA1P+UfDod9Rv6Thm524=;
 b=XiQqi18+YyhIr9Jp/LxofSdtvukvtgP6mOdt6UjUo+LkW6t1t9angtKBNToZtDNFH94DaxBmI
 ZHLqa3Ng2AcAwHU5GxUl96lw/Ogy/hbeR9d2p/tX7R+UA47H7SUR2hW
X-Developer-Key: i=wenjia.zhang@oss.qualcomm.com; a=ed25519;
 pk=Of53/+6KgVgPh1R/xUMTbXVCnBiHTmHby8ySh2ShLtw=
X-Authority-Analysis: v=2.4 cv=Lv0HWXdc c=1 sm=1 tr=0 ts=6b0e3714 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=cWST7JESqA3p3SPe7D8A:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: PUjNVNqSc6qi8W6PNBY2kj2fMLDiNaCF
X-Proofpoint-GUID: PUjNVNqSc6qi8W6PNBY2kj2fMLDiNaCF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAxMCBTYWx0ZWRfX6hCzxgE/cbVi
 ufeyNK+PBst52IwMS5DkgFop6BaF4tNZkHzLKjIBzbJ016qvjiuED5nj3uQ70WHq34XBEiLPjML
 gRKE3ET1Y+wYEuHQoJbJVDPZ6HIYJzM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAxMCBTYWx0ZWRfX752mfljmFLUm
 ZFrVrfyOUHCYACiAuRGk8hNHmp79ckECKZqY6bOHATkv9tJJHFHbt+oh+BMiBRA0qdm1YkzCftu
 d5kPHNGOqwU43/r8h92BFL5OJDgxuhS/3dngHNDeMHF9uhVz0UoCxEVCsje2NLrUddxzOFAKIiE
 FR6prpYGHj3X55YiTEhUGOFE67uD6DeePBwMsT8ZiQAy7p3PpUQcotaL3DW5gLQxDOCjWzU703m
 skofh5/L55YEF34pILoQNZ+7O3wdCLlgMptH+vjvC2ui3mLAi2mJfoAUhiuXKy6MsbEuyqQrEut
 f6xOgvOwwmekrVB1FV0iarVaZS+QNlUPlhxaZVzpHtF5sWBUBfgRrPDCY5TmhTpdHeP8ObpU385
 +GXuCtzKRElWU0mvnHB3LBxwZUiicbqyA155FFG2KHT9r/mEPWZWYgjsHuC6X9Qaw/97J1tGa3c
 iSNMbg6pyLrIfGRRSEQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 bulkscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 spamscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010010

From: Wenjia Zhang <wenjz@qti.qualcomm.com>

When a skcipher request uses different source and destination lists, the
driver maps the source entries returned by sg_nents_for_len(). That
helper does not shorten the last entry to cryptlen. A request whose
final entry extends beyond the payload therefore sends excess data to
BAM and can fail because the input exceeds the programmed segment. This
also affects in-place requests using two lists for the same pages.

Build a separate source table bounded to cryptlen for this path,
referencing the existing pages without copying the payload. Validate the
total mapped input length before starting the engine, including the path
that shares the destination mapping.

Unmap the owned source table and free it on completion and every
submission error path.

Signed-off-by: Wenjia Zhang <wenjz@qti.qualcomm.com>
---
 drivers/crypto/qce/cipher.h   |  3 ++-
 drivers/crypto/qce/skcipher.c | 59 +++++++++++++++++++++++++++++++++++++++----
 2 files changed, 56 insertions(+), 6 deletions(-)

diff --git a/drivers/crypto/qce/cipher.h b/drivers/crypto/qce/cipher.h
index daea07551118d444d2f749588bdfe2ae2c6c553f..4dd927e9325a4c56937823e6bfe0c188a6599b51 100644
--- a/drivers/crypto/qce/cipher.h
+++ b/drivers/crypto/qce/cipher.h
@@ -28,7 +28,7 @@ struct qce_cipher_ctx {
  * @result_sg: scatterlist used for result buffer
  * @dst_tbl: destination sg table
  * @dst_sg: destination sg pointer table beginning
- * @src_tbl: source sg table
+ * @src_tbl: owned source sg table bounded to the crypto length
  * @src_sg: source sg pointer table beginning;
  * @cryptlen: crypto length
  */
@@ -41,6 +41,7 @@ struct qce_cipher_reqctx {
 	struct scatterlist result_sg;
 	struct sg_table dst_tbl;
 	struct scatterlist *dst_sg;
+	struct sg_table src_tbl;
 	struct scatterlist *src_sg;
 	unsigned int cryptlen;
 	struct skcipher_request fallback_req;	// keep at the end
diff --git a/drivers/crypto/qce/skcipher.c b/drivers/crypto/qce/skcipher.c
index 7067c4c20c1e7f8d55c2112dd91a9acdafcb9b60..150a140287df54a983a886d6a9424c68c5a9c0a9 100644
--- a/drivers/crypto/qce/skcipher.c
+++ b/drivers/crypto/qce/skcipher.c
@@ -25,6 +25,42 @@ MODULE_PARM_DESC(aes_sw_max_len,
 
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
+
+	/* HPG 3.1: tag space after the input must not reach the consumer pipe. */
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
+	int i, ret;
+
+	for_each_sg(rctx->src_sg, sg, mapped_nents, i)
+		total += sg_dma_len(sg);
+	ret = total == req->cryptlen ? 0 : -EINVAL;
+	return ret;
+}
+
 static void qce_skcipher_done(void *data)
 {
 	struct crypto_async_request *async_req = data;
@@ -47,8 +83,10 @@ static void qce_skcipher_done(void *data)
 		dev_dbg(qce->dev, "skcipher dma termination error (%d)\n",
 			error);
 
-	if (diff_dst)
+	if (diff_dst) {
 		dma_unmap_sg(qce->dma_dev, rctx->src_sg, rctx->src_nents, dir_src);
+		sg_free_table(&rctx->src_tbl);
+	}
 	dma_unmap_sg(qce->dma_dev, rctx->dst_sg, rctx->dst_nents, dir_dst);
 
 	sg_free_table(&rctx->dst_tbl);
@@ -131,17 +169,25 @@ qce_skcipher_async_req_handle(struct crypto_async_request *async_req)
 	}
 
 	if (diff_dst) {
-		src_nents = dma_map_sg(qce->dma_dev, req->src, rctx->src_nents, dir_src);
+		ret = qce_skcipher_prepare_src(req, gfp);
+		if (ret)
+			goto error_unmap_dst;
+
+		src_nents = dma_map_sg(qce->dma_dev, rctx->src_sg,
+				       rctx->src_nents, dir_src);
 		if (!src_nents) {
 			ret = -EIO;
-			goto error_unmap_dst;
+			goto error_free_src;
 		}
-		rctx->src_sg = req->src;
 	} else {
 		rctx->src_sg = rctx->dst_sg;
 		src_nents = dst_nents - 1;
 	}
 
+	ret = qce_skcipher_check_input(req, src_nents);
+	if (ret)
+		goto error_unmap_src;
+
 	ret = qce_dma_prep_sgs(&qce->dma, rctx->src_sg, src_nents,
 			       rctx->dst_sg, dst_nents,
 			       qce_skcipher_done, async_req);
@@ -160,7 +206,10 @@ qce_skcipher_async_req_handle(struct crypto_async_request *async_req)
 	qce_dma_terminate_all(&qce->dma);
 error_unmap_src:
 	if (diff_dst)
-		dma_unmap_sg(qce->dma_dev, req->src, rctx->src_nents, dir_src);
+		dma_unmap_sg(qce->dma_dev, rctx->src_sg, rctx->src_nents, dir_src);
+error_free_src:
+	if (diff_dst)
+		sg_free_table(&rctx->src_tbl);
 error_unmap_dst:
 	dma_unmap_sg(qce->dma_dev, rctx->dst_sg, rctx->dst_nents, dir_dst);
 error_free:

-- 
2.43.0

