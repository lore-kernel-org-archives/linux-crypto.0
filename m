Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841638;
	b=m9aFVyEp+oyNSRnW8/1DUPRFynN/whtIjTDTJbqmdH/pygrP0yp7qoZ6bCZGVNWUgGch
	 DXDrGvr50INNsvrk+QCnkSyfMztbNSPMj4mn//DiUXpt78NtgdwEIBAVdR6FM/S8Wx1co
	 cAob8dhbPHEnF4dVMakQRUwGeVYRVI7ic7gtVYo7xzAhhCzCyy/2eXs4/nwvc30qeugxf
	 NfhhP+Awvc/yYcHcMHPGC/dG0cT+KfHR3xKqCFj7KC9qpU83eDKRklgVPw+VvLlnZpzUQ
	 Pwjf3DRlgboqGVVtbiBVixbIS4NBspSFXh4TYcvF8oPyFpUqY2/ZOg9J1BEEpdb52rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841638;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=XE0bL9bxjWzrjo2wjG56X+KlbMml006Px5csM6OdHvA=;
	b=IfQZrRpt1KnxnTWsvcidQHbK4ZrKXIYBTLnV1eUJUun0Ax4taeVdAzDMca0kFSO8B6Wk
	 3liR2xWOGYZV5R65xoau5MvYAWKw0QkPa+j1016Z6hk8mhEbptFRuChQOpcUWPy7d2GPf
	 m63JEY0AbfMW45ZfhYBFiffqDosMQWjm7GDRNy7MxN8fWOuACM0Uau3RjbwCx782cbHU+
	 JJGGImPWZPIMVq3PEWyyF1hpEY40RjgNWW59Gq24excRxLW9brchV/V2U6lc/F59cu6Md
	 aw9PY+CkQfNbyVV1NUeSZgO/nLNn8sfV2HDA+Z2XpQ+92iQWaBPzBBJkisfV7csotKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TBRWZjh1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MaPjVRey;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6512E606A684
	for <linux-crypto@vger.kernel.org>; Wed,  9 Dec 2026 18:40:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6512E606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TBRWZjh1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MaPjVRey
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9H9sRX3135973
	for <linux-crypto@vger.kernel.org>; Wed, 9 Dec 2026 18:40:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	XE0bL9bxjWzrjo2wjG56X+KlbMml006Px5csM6OdHvA=; b=TBRWZjh1LktqsYNj
	uz03ZcxqctuWEmgDMXW7He+zoNDFP9oD+VcnxvSdWKIKPKnf4noq8eCEIkDF7Jzi
	lAxJ508+k3tdGpX1edu4utnZPQGcVblCLdW99ll6SHvl8yv0BqY8HMVU2HiDgeZG
	iJ5yCHn6EMFCd2+XZsf9GY1RfiQkqMZAgvUWqETPYL6uw3dUDnfbZk2cmDviM0TS
	VLAsoMh5iFlEXlNwPocOyM/7lirqhSueRIV93rl3rgkupMWeEPdeEq0QKpQOWjml
	BEyYqoJpoQXny2srkynztsHVbuS/qjus6uYp9dOJsGYR2YC52IIK++H/EMFRO7Ue
	d7TWkQ==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb520gy2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Wed, 09 Dec 2026 18:40:35 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e1b177df04so941130b3a.0
        for <linux-crypto@vger.kernel.org>; Wed, 09 Dec 2026 10:40:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796841634; x=1797446434; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XE0bL9bxjWzrjo2wjG56X+KlbMml006Px5csM6OdHvA=;
        b=MaPjVReyJ1pQMiNQ6iqxyNpKqwlYcOb05SQJpYKJVxz9OWnqMe3s55HxhOx1NJ1ZPe
         aa3uT7CVRstj7ulRpQZEGyIO/Q00mpt0sKalVQG4traSDA8ZzbpiAky6uFSpUlRs49OK
         Mz8ROX30W1xe2mD2T6M7cHXCUyxLKTzmNTbC0x8aXLdE6krgUQakUKetrNuvcgAAndBS
         i19Q7kN93VSTj6gtUk5SNDUvYVhsoUwKWOOR5lBTBfd9qTP/Qif9eMqswcupCgZY3Y3/
         4/APztoJR1Pe+M6hUYKd6HMuPlVJAHJeKUxseWWS76nSxFDIAxy2nG9WLFIaulkuhYs/
         IdMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841634; x=1797446434;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XE0bL9bxjWzrjo2wjG56X+KlbMml006Px5csM6OdHvA=;
        b=zgIQ6EMrQi4NM2x6GIW3qscPPR3bVTqjkmNdHh/WAQii4kztKh/pzOruFdbyCVf91Q
         lf2iWx9xwOLZuOBmpGl2VkDmxm8xeuSy9i2HLkfd2LlMh7TDRuxekTa4DcB6s41xRit5
         9tOfhESxECLws1aE6QTsffudKF2ak0tWK8ktkdP2GP1A+ySuZxAJFuBawufyaMP0ZFj9
         dZzanDQAzMlhpAuGdwrwFm4yiHosvSohcXvCzXjxMJxxKkfRiPAkTqx1J5rpmyAYADYs
         BxMAwLIG2Ak6mla0Mhq/U2jdJ90tarxvKavwtIsh34cHaBMOIseXiHrJqoIdtAEH5eCA
         egTQ==
X-Forwarded-Encrypted: i=1; AL+hErGS2WHKlOvQ0n+TieyRckPDnaEhFvlw/ANfFSKwkKOnfLE2eHUUn3lWLsV+2dc8Nu6JxOkalKP7rFae8OQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGhbJxqaGSyFOpOE37bHKfEuHJFjMFq+afkNCg8djQ9HWdmfVTR
	6Ony1cJiMGbRhQ8wRxXZH9oGkcVra50H4PKg8dypiZfAfUtgL+aRg/e1N7/XDXpfbgPofIkk9As
	cHTsH3XbFszIOd7wi9OZDMBg1YYKD1yOLhiiGK5W2qgvVtcR+/2C/ZgbAmfpOzMWXkQg=
X-Gm-Gg: AZFdTZfWpnX14YZUyTgEpSa5dA/pEjPMjPSQ1OB/g3IfbvIaCytt071+UTERwUFCNXL
	VqWUTX/hzPpE9JenIeYZfdSzQvwkXeYet0w5TLZQgIAAnl9100imJKVdLs2iEfpmvmGSaKPKjlS
	QV2cJy8uc4ps/v3w9lpI3428sk99n9HVncxdo7B1GSNFqgWdV3aZKK1PRu3nHxhmuDW6aiT3N75
	Q9y+tkx8pFVW0OUMcnCIHRvBOvJWZgkCQLcZPqLyKbFDnGh7rOCWAEA+FWQ5mcsPmRLtG3dq2mH
	hrLyF70a2hxeN1w4gQNS8ewN6YJC7/dQ3KbjEzabIP0dT1Dh/PouN6OFRMorkKnjw0P7bNAAdKH
	PY7Dm7KanCAd2j/Q/gGYdDWFb70OksgB02lErgKeSAjGyT4ve6AgJeR8BXnntp3VizBlTcEN2Lc
	60I0jdEF02SlRVw63EmIvEIfvBPPHBZBZHk7WgeWuYPt/1cA==
X-Received: by 2002:a05:6a00:990:b0:8a7:3c62:30f2 with SMTP id d2e1a72fcca58-8e4fbf8df1cmr3765853b3a.36.1796841633959;
        Wed, 09 Dec 2026 10:40:33 -0800 (PST)
X-Received: by 2002:a05:6a00:990:b0:8a7:3c62:30f2 with SMTP id d2e1a72fcca58-8e4fbf8df1cmr3765828b3a.36.1796841633491;
        Wed, 09 Dec 2026 10:40:33 -0800 (PST)
Received: from cse-cd04-lnx.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fcd79224sm2299191b3a.56.2026.12.09.10.40.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:40:33 -0800 (PST)
From: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 02:39:35 +0800
Subject: [PATCH v2 7/8] crypto: qce: Size CCM decrypt output DMA for the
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
Message-Id: <20261210-codex-qce-dma-bounds-upstream-20261201-v2-7-0031e63a95bc@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796841604; l=3150;
 i=wenjia.zhang@oss.qualcomm.com; s=20250717; h=from:subject:message-id;
 bh=LEpKD3KvXiXJEctHO2syq4G9EKK6liClZoA6r1DyhAM=;
 b=YGfioVrMYWkrQJrYwmjfY1AIZUG/9P99K9sVgqbFMKvIwoI9Uwm+r8ZVdmMakGzTWfD0BkPRZ
 tGVGto49hMvAUrvMNAL0LyxJVyVuSU8oUEawAhP7lcFoSJUflcS+icZ
X-Developer-Key: i=wenjia.zhang@oss.qualcomm.com; a=ed25519;
 pk=Of53/+6KgVgPh1R/xUMTbXVCnBiHTmHby8ySh2ShLtw=
X-Proofpoint-GUID: RndET-BnrpE5hxK29gD_8gqABAgv-INh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MCBTYWx0ZWRfX6fX3Hls3mLnb
 9SDRPIZCYvV7LLlMTktdH4V53XhboV13zG0kH+F2E/HsezVtApudp6ARkYKm47Btfu++KJeTYql
 oLAI+Y84ElKMKjeycCyKx7G2zNbfPsJboFqcYNjzNPAsCWRrzVwqz2cfxqYhYWfXdnUf7uSDLyC
 J/0/PgcgYlCBa1ZihSQ8vaTLX6aa6gd6ZLGQCMfXgynaE7Lv01Le9SdKk5JXsyI7uxlpF7K2KIP
 Zufn2ePT5khngn1Wz2RbclUG4W5xachTW64/BPKoMwt8cQiUvQGI1cWMKBcFEtAzKNMlaTnjUUA
 qflSkFBjEibHfoo5e/aDa3J5b3wIEQw0OGM6lnKzn+hLbadRY0s/kzrSk3YhjfFoxsuf5A1ADsV
 Yi/jQc0yUaFI57CObQBWmfScr4Piy/LhTmtQPfrGJvElW6l2CMN13xnsAxud4iNR1jSzoUXoaxT
 /5Nusj9dC/D3n9PGr9w==
X-Proofpoint-ORIG-GUID: RndET-BnrpE5hxK29gD_8gqABAgv-INh
X-Authority-Analysis: v=2.4 cv=GZSCDgXL c=1 sm=1 tr=0 ts=6b19a0a3 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=MSZMnWkD6AfWQVb7Bg0A:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MCBTYWx0ZWRfX7uKANcSpcex9
 Hbr7WlMP9EI9TsBJrJga1Q3GqQ4Nf86YVYf02dpQdQzS+f+wXrN3vFwFebUsEY1nsHPGCYVWgxW
 MqOaZNc2qtHmrzCEvm+lQiK7ySzmbU8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 malwarescore=0 spamscore=0
 clxscore=1015 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090070

CCM decryption replaces the input tag with an equal number of zero
bytes. The driver instead requests a full BAM burst for the result
buffer. When authsize is smaller than a burst, the output DMA waits
for bytes that the engine does not produce and the selftest stalls.

Use authsize for the decrypt result tail and retain the burst-sized
result buffer for encryption. Validate the mapped CCM output length
against the payload, formatted associated data and result tail before
submitting the descriptors.

Prepared with assistance from OpenAI Codex.

Fixes: 9363efb4181c ("crypto: qce - Add support for AEAD algorithms")
Link: https://lore.kernel.org/all/sashiko-outbox-242405@kernel.org/

Signed-off-by: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
---
 drivers/crypto/qce/aead.c | 39 +++++++++++++++++++++++++++++++++++++--
 1 file changed, 37 insertions(+), 2 deletions(-)

diff --git a/drivers/crypto/qce/aead.c b/drivers/crypto/qce/aead.c
index a42e29750182ad43e8b487868856cbb82418de94..ff7a83234140c999fda502383f01e23bb2ed0bf0 100644
--- a/drivers/crypto/qce/aead.c
+++ b/drivers/crypto/qce/aead.c
@@ -92,9 +92,15 @@ static struct scatterlist *
 qce_aead_prepare_ccm_result_buf(struct sg_table *tbl, struct aead_request *req)
 {
 	struct qce_aead_reqctx *rctx = aead_request_ctx_dma(req);
+	struct qce_aead_ctx *ctx = crypto_aead_ctx(crypto_aead_reqtfm(req));
+	unsigned int len = QCE_BAM_BURST_SIZE;
+
+	/* HPG 3.10/3.12: BAM decrypt replaces the tag with equal-sized zeroes. */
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
@@ -515,6 +544,12 @@ qce_aead_async_req_handle(struct crypto_async_request *async_req)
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

