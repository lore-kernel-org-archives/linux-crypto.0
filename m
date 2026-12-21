Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854845;
	b=y+QBZYsSf402nEbaOTKhVDMevHDf9Rg/xGYHk95REtxinI2YB2U8g71NhJJeeu0geJlP
	 6n5B/tk1lYa+Kmgp69uVMGfVqqSfxPdAAFshA36fpEf43XZ5lfdrAK3rD+Ujn6zzjsbw9
	 vLCjkUUHn8cZJf7mXXqvaDAN70gs84T19ZURWx25w5yMnheI66JtJEUKHJXthGk2MMw7n
	 Bo3RPt+nwb+y9fxchQ6qNd0vP+uT8952SE/VNV35W+uz+cBqI+FlpO69nQuPygy8THlc+
	 /2ix/vFWB2yM9u1hPw6I3Ti71sap+FTcPhBTt6mJ29SFrpYI0YX0N75amzr+zEi4gQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854845;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CAzDcaC2oWoeENZBCDOdGDD/uYEp4B2L80ku6unW6RY=;
	b=keK8h0otGdHfblXbQc4q4rnSZFdCVLwbK6bVSKa1I8GTjOATelr0gCYmoQ8z4TTGF6v9
	 Z/vvMF7JnHG6s0f0id9odgvxvVOwnX/se6u5vdcbQ3EqN6e/xDQWtJ/5pNu1ZG2X4opC/
	 jo3DUVMDDpMe7pa5b7HEmMhv7wQKJSe2ElBvoWrGuxd/AWUBQ6L3wUJmcfn5fHQKjgn8S
	 Ya7wy0xcoBDXo8ZRNIsbAnIjFgNuserA66I73/cydDMvcFKpfA4PTbGFW4wFR6374FwyN
	 KcV7tHMHV9B2yWmDuRhue3kBjXr9iUBm+i+w0UuiSQnGgCUTPrVCLOCWZ9o1BRkJNiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ibasOm0S;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FahRkMKS;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22446606A332
	for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 12:07:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22446606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ibasOm0S;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FahRkMKS
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBVPql2350057
	for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 12:07:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	CAzDcaC2oWoeENZBCDOdGDD/uYEp4B2L80ku6unW6RY=; b=ibasOm0SISid5szQ
	aNK2/tgagZ+43+rHL5gniE8jTidTB0K+Z/H2UAfICGCbwp4Uy1GxEJy9xuxi9fvu
	tJ0Me+2N4l1tGOGFzOvNiKCMsYz+Qc1FnKA/pvl3S6zd6afppHNKWgef2Pi93D6M
	faKfuUOIEBQFmCkLS5ZoH5xVzatiNF09ZtZ9XNYkzybixZNpBSUxPcsO0F4XiIEr
	ejJ6nyM+vg00xcAWEXCN87MOUGR2xLDMqs1sKN2bp9cT6qjC0+weN2TxkXbwvCnV
	1JCfbFvNwmvgxOdsbTU3qbm0DGKjrA0B9dP8aegvcEuFeBqmoW9guxrx4RJ/WBc8
	Co1YkA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy1j93xn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 12:07:24 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f596583959so15748755ad.2
        for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 04:07:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797854844; x=1798459644; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CAzDcaC2oWoeENZBCDOdGDD/uYEp4B2L80ku6unW6RY=;
        b=FahRkMKSzY7KqQO9QEu0pS7RkGXWs01ahH/oOKaNQ0uPJAXJ2qmTwc2LyvGG6WtyA2
         rMQwoJgToVM3GuLoG263S5Qp2dbxXntstP2cmMoBr9llhpCaqv5BQ8ns5gyGOTKeaGp+
         wQVmz58hYZpijUyUWmiwsrgEbYRZpxVNjAO2KntuYNSOi4ufAt8VWuZkS4M/+jPTnSgN
         1zjQKf1oFEqWZpfnao97aA+AGoeQX01vrVpDsQ8l7tXwdnxAsplRt0zCcOjz9x7KXM/1
         YZcisChng7IOoKMq4/ZGfJdTaw11AZaI67xdoT7mNLeruaftd7E3nlph5Fmx0zHmxzYs
         k9hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854844; x=1798459644;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CAzDcaC2oWoeENZBCDOdGDD/uYEp4B2L80ku6unW6RY=;
        b=zqYoWwt+ty+9Pwp1tajuamE+aZVSfku2m3ZICxW0RMWEDbCyRxvE3KV9PxJbgKl4R9
         SXv6+RrvqAjLouHQaKSl3XC2kv47AfznSAyW5t3m29mqn0pgW6zpk+z5NVYVwvqGNkbD
         BGojOysIvrYKzCtZN4Y6n7I8vk0J55aCjNSIbLnpzKzx2hFPdReLLIIte1rec5ZlBRJ9
         ihEFvZneCTSBc05Z1EozadOxEQKmY04GPcRkhuK6cYXudPxvHneqWL2VVkroavn6TEkk
         etL79XTZeq5bGXJUVtsWBtNCQvieEw8eZuAkYwFT/frV0jR4drkRrIMkvVAHFf0sxk/J
         IvuQ==
X-Forwarded-Encrypted: i=1; AL+hErGCsMtUoGB0qvZBnzKqM5AuyIrFbaU+KOid8d7bshSuXu6+MrSSjvP5rD0hN5K/PKyLtFnsPhqtgWPX+gc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHw0ngPmFAKB7GdHJ52lXBLmE6PCBmEqXWkK5WPkw1OCDAN9b8r
	ekeEeOKRdkkqqfiF8Sgx4b/OcPUbV7QbwInpK+2TgZecT6NiPhQH31LySBfCOZCRXCYxmdx/HLo
	LmQ/4nfFQ89dWX+CtytNN/xV4nnobXfPMjvxTucw9ye6GkDwDXEN53u6taCHsOujNG2A=
X-Gm-Gg: AZFdTZfBR22YIgNik68H/1XPkeOZAeuEwFyMPQe2Q/VulrB3wXlx+TyuOMRtnBTMyqH
	Qci+acrcX1iHD8R+pYDN0751y378bO2PE/Yk8RHH0Eb1dUdtp0MlFyeJa0x5vl5nMtOI4CAVk1S
	PaI+2GFmAOlGpnkjXl9NICbCQ6kyJhyHrNcuJMvsAZ7eRcvwbLIMkQhBBfAwyYJTvV7hKBO+JGD
	JfygghOb4EAR83TrBj5OHJ+6ehfiJfWmzUKWxgixYpEVBbRvXFsWP8fy11dNCcg8UKKn4/Ii0VI
	CyajqWgB7G24H/FPaKhtvJn8riLaOy01qMJU0AaISLwz5/dFIk5/J92GSGHYw/J72LkdLjuIV4q
	6cLqbXFIADi7pLDr4kdw5gb6NBt5jSRqIqpG8kE6NkPGdNfc4evhuepAwZXoV9e1SSrMvhIvHws
	krWXLwXAHKXdZTeOvUgahG+lc1Nw1TXE9LPK4EK0ZHoxU/5JSn2bR6ADuk
X-Received: by 2002:a17:902:f78c:b0:2f7:55ba:f3a6 with SMTP id d9443c01a7336-2f755baf547mr9645225ad.3.1797854843789;
        Mon, 21 Dec 2026 04:07:23 -0800 (PST)
X-Received: by 2002:a17:902:f78c:b0:2f7:55ba:f3a6 with SMTP id d9443c01a7336-2f755baf547mr9644885ad.3.1797854843273;
        Mon, 21 Dec 2026 04:07:23 -0800 (PST)
Received: from cse-cd04-lnx.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52a056sm44711935ad.69.2026.12.21.04.07.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 04:07:22 -0800 (PST)
From: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 20:06:33 +0800
Subject: [PATCH v4 8/9] crypto: qce: Size CCM decrypt output DMA for the
 tag length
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
Message-Id: <20261221-codex-qce-dma-bounds-upstream-20261201-v4-8-86b03b18ed33@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797854806; l=3282;
 i=wenjia.zhang@oss.qualcomm.com; s=20250717; h=from:subject:message-id;
 bh=1EzcQZSvrmbGVOmeIEtISOw8AfWxPkZXPY1fhZOqJCE=;
 b=k1337YfWMeILL4BX5ANoHqjhcFVJBZbBVxtN0Ark/wzy0/xjtoGNZMuYpjxLAEm0xmP8O7vU7
 4QeEf53ELf6C/lyFjP1ioYQjoL4xxb8DjvSRXDi+wl464Kr1pz6LCcX
X-Developer-Key: i=wenjia.zhang@oss.qualcomm.com; a=ed25519;
 pk=Of53/+6KgVgPh1R/xUMTbXVCnBiHTmHby8ySh2ShLtw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMCBTYWx0ZWRfXyaSlUGreymD3
 Jgsvi1dx46UuuJcWr4HkvrUKFSMnVyLLeJa0ZqSv0TypuKRSXeB71N1uRfMdKOvwFEeLXkDlD6/
 68Hkdwtvs3eLstSKzHaeviej5vQyL7U=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMCBTYWx0ZWRfX3ilxFp1SnrQ1
 pptWTWwkSXATqtD74lodojyBugkZPK7tKHekl9vBbjojjkMRVykpAho1gBRx4pw6W3xkT4JfRHh
 LdTg+NKqWymIZc+Lu2kvpn4uoEb2fzrqVXnhoKR2o/wXzSb1NMXhwy9FBmn9ccvqwa7hIJexb3s
 yo7KIyK4LEeLynl6uf1+64T8K2CRh00eiO2bzcncU0fKAB58VMej4zdpNrGyjs8xnslw9NW0KOI
 lKEKO50USUP+ByqDphA6L2HDW+kKTBhhHFWH3Mil/UJD1a1w8129TLsoahppAsTnlpUG7A0hrdo
 M4ZSbpCmYEZ+cIvwfR4KfNXlolY4XHdB5iIH0ZPq1RQCIbgAtdf44qw9yi1ZlQm6VRmsebGE41t
 bi8YaGVKzWDIKn9t8SzZIuNEosviVcUMV6N2ljqsADTOWROc1nhBKVp6t7mPdoElW3GcWSu8QSu
 elor4izIEfE3ZmVGf7g==
X-Authority-Analysis: v=2.4 cv=Y95tIReN c=1 sm=1 tr=0 ts=6b29167c cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=MSZMnWkD6AfWQVb7Bg0A:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: OWuM0wKngsfKDCAlsn_zodE7sJSC01C8
X-Proofpoint-GUID: OWuM0wKngsfKDCAlsn_zodE7sJSC01C8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210030

CCM decryption replaces the input tag with an equal number of zero
bytes. The driver instead requests a full BAM burst for the result
buffer. When authsize is smaller than a burst, the output DMA waits for
bytes that the engine does not produce and the selftest stalls.

Use authsize for the decrypt result tail and retain the burst-sized
result buffer for encryption. Validate the mapped CCM output length
against the payload, formatted associated data and result tail before
submitting the descriptors.

Fixes: 9363efb4181c ("crypto: qce - Add support for AEAD algorithms")
Link: https://lore.kernel.org/all/sashiko-outbox-242405@kernel.org/

Signed-off-by: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>

---
Changes in v4:
- No functional changes; retain the direction-dependent result length.
Changes in v3:
- Remove the inaccessible internal document reference from the comment.
---
 drivers/crypto/qce/aead.c | 39 +++++++++++++++++++++++++++++++++++++--
 1 file changed, 37 insertions(+), 2 deletions(-)

diff --git a/drivers/crypto/qce/aead.c b/drivers/crypto/qce/aead.c
index 1f6477037029efe0c406f2dbcba0b19231765e09..c9bf041374566f8327fa24be6aeb60db93186ab5 100644
--- a/drivers/crypto/qce/aead.c
+++ b/drivers/crypto/qce/aead.c
@@ -92,9 +92,15 @@ static struct scatterlist *
 qce_aead_prepare_ccm_result_buf(struct sg_table *tbl, struct aead_request *req)
 {
 	struct qce_aead_reqctx *rctx = aead_request_ctx_dma(req);
+	struct qce_aead_ctx *ctx = crypto_aead_ctx(crypto_aead_reqtfm(req));
+	unsigned int len = QCE_BAM_BURST_SIZE;
+
+	/* CCM decryption replaces the tag with an equal-length zero tail. */
+	if (IS_DECRYPT(rctx->flags))
+		len = ctx->authsize;
 
-	sg_init_one(&rctx->result_sg, rctx->ccmresult_buf, QCE_BAM_BURST_SIZE);
-	return qce_sgtable_add(tbl, &rctx->result_sg, QCE_BAM_BURST_SIZE);
+	sg_init_one(&rctx->result_sg, rctx->ccmresult_buf, len);
+	return qce_sgtable_add(tbl, &rctx->result_sg, len);
 }
 
 static struct scatterlist *
@@ -432,6 +438,29 @@ static int qce_aead_check_input(struct aead_request *req, int mapped_nents)
 	return ret;
 }
 
+static int qce_aead_check_ccm_output(struct aead_request *req, int mapped_nents)
+{
+	struct qce_aead_reqctx *rctx = aead_request_ctx_dma(req);
+	struct qce_aead_ctx *ctx = crypto_aead_ctx(crypto_aead_reqtfm(req));
+	struct scatterlist *sg;
+	u64 expected = rctx->cryptlen, dma_len = 0;
+	bool decrypt = !!IS_DECRYPT(rctx->flags);
+	int i, ret;
+
+	expected += rctx->assoclen;
+	if (decrypt)
+		expected += ctx->authsize;
+	else
+		expected += ALIGN(ctx->authsize, QCE_BAM_BURST_SIZE);
+
+	for_each_sg(rctx->dst_sg, sg, mapped_nents, i)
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
@@ -514,6 +543,12 @@ qce_aead_async_req_handle(struct crypto_async_request *async_req)
 	if (ret)
 		goto error_unmap_src;
 
+	if (IS_CCM(rctx->flags)) {
+		ret = qce_aead_check_ccm_output(req, dst_nents);
+		if (ret)
+			goto error_unmap_src;
+	}
+
 	ret = qce_dma_prep_sgs(&qce->dma, rctx->src_sg, src_nents, rctx->dst_sg, dst_nents,
 			       qce_aead_done, async_req);
 	if (ret)

-- 
2.43.0

