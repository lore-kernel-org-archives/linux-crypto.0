Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797296533;
	b=Gvmw5LqlTFf+lD0KC9lEVbiGa3JsfAnBdLUKzfBoI8UQqCCfc+JhmzCcjxEcgSOSUJdW
	 eekPkgnl9UPNLs3fvj9fO7gDs9YLEXZwLsUTyN/2fz4h5+SDvC+U0tuW03XVsNQ7Ap0cX
	 rHZ10OB06TtKzdg4lNeA6NORyfiUkqmzTzQQt+I653I5ZFdJty6WKbbIa8NY2xxuUmLtp
	 00md1N0ZKtfwSGyE/WYS0blwltwGbNLCvMOGO0K5gNoFkVlhf1QIJIEn8Kok7rOytDiVf
	 g+LYEDzmnO2d9SdyNHaFwFUNwhBT6WcKUxSOS+jB7mVAAvDM5C2J75Sxtq2oajxjhNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797296533;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AWLRAjOHOrYk+jR7rl0B7L/GxczYihTuVEA+FQUyKqM=;
	b=cQ9iTp7FGjZSznv5cjMatZeHnDf3lrtCNf6ugr3ax3okIN9I4mX8HVPypoiZJ8r5FiVp
	 ANYTMAdUY8o0cBtLgZB2+84+FRW27uxOG2Sp1jCvSLkCszG8RnT6V7Q3ENSs1JzZlohxI
	 Naz/Al6Si9C7k6ih5V7vPVxwlJwOkzCRXGzqFFlC90qlwJB1Npzod/9DQEPd8HfZV26cf
	 i6PoGbGE3mXfWjjXm0ss/1j45gqnqQS+qOzoQSCm2mWkmsDYIrpoDm5SwoCsYknfySFRc
	 r6FCtIHi9RFBq3MIy3B0eMojO1TIU5POP/YsQ4qD73odOZjTE94DpMVjfxC/a3fuIvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xk1wfAF0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PON05x7f;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24E4A606A336
	for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 01:02:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24E4A606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xk1wfAF0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PON05x7f
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEN6SLf2788018
	for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 01:02:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AWLRAjOHOrYk+jR7rl0B7L/GxczYihTuVEA+FQUyKqM=; b=Xk1wfAF0ojgGF+Qk
	G9Mvr0YntwrG80wylLEI2Wuojf4whB3omo9aA+S+Ea/z6iHhhZLKQ4BNtExBg/H8
	KSR+EfYyBghbJ0qiON5r5IH3KGjlw9jL2wW+91lJ3w3JAJeTEL8GNki7LwzaPyge
	yoVZJabmEq6pSjDSl8HQtxx9dTtQH8DE25uu+UwvesNkhxNIOK+rPed2tYg4aUrH
	MORZ1ZZ/sJEQkeE74OCPNyfUzJCogmckwlFvPEc6r+Z4L41macEdk32EYYRFadRe
	5ndEYAgLJwozXLocFiqaXZ8tvKAgpYJI4R0w5jUz3IozlOyNmXNlsV0lKTzDHCoT
	Y7ovsg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf9fb5nn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 01:02:11 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b93133b79cso112263a91.2
        for <linux-crypto@vger.kernel.org>; Mon, 14 Dec 2026 17:02:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797296531; x=1797901331; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AWLRAjOHOrYk+jR7rl0B7L/GxczYihTuVEA+FQUyKqM=;
        b=PON05x7fdR7kEeNFH3pAfkdIhaM/lvbLia8mPJjCnUoJgT77hqN4HIlUB+64odBBwA
         fVeSwe8ah0Otrwc+DbWY6RPlMQUsXhPiwnoE77pWAginPwya+b1qgULT85v28NmBNMIV
         MJu2pXMp2fDE7YBnk0K2M4rc4vDm/FpuOh+Ot1dXvdaWlg3t8BUCOwc0Fp/5hX0Xkvoj
         lrLt5qcmcYv0IF73gtB72uU3puMPGXuDqfdpE63xNYKkfpsoA2fMLbSZnvDNWfIuGCJ6
         Uz5G0tvJYhP/IK3rl5Qnf76yZ8153MSreOn0uXVGSQeUyNTHt5lzudpDKi4Uml86XRVi
         ZyDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797296531; x=1797901331;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AWLRAjOHOrYk+jR7rl0B7L/GxczYihTuVEA+FQUyKqM=;
        b=RRunQ2gUUQaif2GNpke+NFun8Af+1lVCUF61kng8CVnFMV3wUTWIlHkjhXvWMBvnqs
         /PQOBhbv/EonVOLLIimXU0Pvuwo4apsfRdTq+ui54coYBz30hliA14iAFJMDq3lXgFY7
         BuOaLMjIHIojZzPBRE1wIO1GImRB8blgEJaF8nLqjR2EjWTumvx92QTXK7bFwH/HqoH3
         L04Nf/B3sKHIZxPJeNc3gjKvqrQ37rABbSOfkyFAkfrdZ+nwS1d8dyZ0PjRVxd4QxEWC
         c3wFGEVdG2VVERbYRJPDohqr4oms/7PI0g/XeY2QV1BW9h9HLD2+BS8e8S5H7sZ5E56M
         wWJg==
X-Forwarded-Encrypted: i=1; AL+hErETrOviD4NfOvU5ImjViGhurXyhFWf2Lpk0evrAZmLDmjMRlWIB0aTPPL9jwhcyFNNXxq0Ldc+2vwA/obk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHK4JPX9HjR/ySxmIXR9lA7/HRVnOvU7lZGy+U6y+KZP3PmI/d6
	LIcpcyMxA5jDkU7MyQcM7SC+BAqiWlZ73x+nwaIHyWCkeJbiK1U2lrF/rL6iiNOcXUgk0OCWAfv
	/JYxH3TGzAYSVyxMVCbAfbQqkOkhIm0H/7ENqXKnTM2acTptSs1dhFP/IFnwztuyqXUnehIfJXS
	U=
X-Gm-Gg: AZFdTZdD6n+QDF8qlaHT77ckyDwczn+KHzcjXkzQ3LDI+VORHLzYGsSmWuWZCQ9sEZz
	Q/A234h1USmzNfuK2L9kDcYQuRFUri6IZl7lVUIUfLDyfaGQnfyQTbyKeLSVvqrIM+3JhILyP9g
	wBiCzjjkWbNuI2MNeXI8U40pM50ta4wSf4HCKUf/z5t71uziPGR/Hs9Vw0qmlvOgAO+8ibHDRdr
	6U5oyaLyGiRIUyuX0urwhlDdiKy/D89bSTCpa6uQKqXuQmnpdLTy3yzy+yrbhotWbIqPf/CUJhX
	0h3ozxGRqtDPCE0Iltx0Vl3OkN0cagWXTuDw0WHq3CC4uUWKU99QXUYTEH8uQc8GeAUxOu5MbZP
	6hxYBOeHbUnUjWNO2Ll3UjtOK58eknuihMo/h8CMNxDGwgVxXqIwfqrfRenwF3rWa4xNl5OttKK
	4jvxn9CFw6X9GpG0fLnk0U13RUk52HwXkUeijPy7L0IgHJUacKGw==
X-Received: by 2002:a17:90b:33d2:b0:3a8:495b:d64b with SMTP id 98e67ed59e1d1-3b8e9d2c240mr5817573a91.4.1797296530606;
        Mon, 14 Dec 2026 17:02:10 -0800 (PST)
X-Received: by 2002:a17:90b:33d2:b0:3a8:495b:d64b with SMTP id 98e67ed59e1d1-3b8e9d2c240mr5817522a91.4.1797296529786;
        Mon, 14 Dec 2026 17:02:09 -0800 (PST)
Received: from cse-cd04-lnx.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703c94sm89409b3a.15.2026.12.14.17.02.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 17:02:09 -0800 (PST)
From: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 09:01:23 +0800
Subject: [PATCH v3 7/9] crypto: qce: Bound AEAD input DMA to the programmed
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
Message-Id: <20261215-codex-qce-dma-bounds-upstream-20261201-v3-7-fba1486dbf2c@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797296499; l=9390;
 i=wenjia.zhang@oss.qualcomm.com; s=20250717; h=from:subject:message-id;
 bh=OfZBarljVkyGFnN0+r0YgbQ06fpOkjhADgk0HfsT75Q=;
 b=NgVwbswvNfH1eVkUlQqNqoHV4qv71w5u8wq6ZYOHoCRQoPsQSMTTqVkq86Rsd1giwJbsFpdjQ
 kU9Gzcme+nKBMlxo/ckxHczYK0wX1PKCVJF+Ozt1rVg2IkFHY2mWD+x
X-Developer-Key: i=wenjia.zhang@oss.qualcomm.com; a=ed25519;
 pk=Of53/+6KgVgPh1R/xUMTbXVCnBiHTmHby8ySh2ShLtw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAwMyBTYWx0ZWRfXzc7lGXKuJw6e
 puBuWULsVXr1JdWSWE1Uv1A/zQ4mz2R9dD0FBDrqKOnOm+w3VeDFc0boJ2lpTRTScRFrr6hWmIb
 Xzc7RIotFN3+qmWyuDGywvWSZosq5r4M1oPifuCmxRNy6LvQNO9D+To/4SbH4tv3Co8iKp01qau
 DpaozneX633XGvf28dhiJYGVhVJcL0T4c1KiWM9XKMCdJXTnVOBAiQmlaXoowW9nOg9rgX2n8o3
 2GwF6niAlhirInMYkNqeAKqtHVFDHRFbHe37SQIzT1hMG1gDFRqUivlpFgc13jRThw75iD0otuj
 ahra9eCCqGIZiWBouI95vhYpexQDeTvQuDONF+cp1A297fEKhCYKldn4U4jVtAMecW1nrLMqx8b
 bNzuxoxMfRUk6pCL/pQcpp/fAiJ8F82j+lydeq73ogh6LkLTfSylcKx28IDmZDrzTfhVhh8viX7
 zQm6p8f5OWTCgJQ7HVQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAwMyBTYWx0ZWRfXw032yEhKleTv
 cQgUj84slzgg1v9+yeNzV9Gz5PC2KmNzdWearI8WdOiKYg/1sJP2MVA40GwFXCGVlCopBXkcMFy
 wJeD/y2/QgewwVlsE1SxH0aNRTCNRWg=
X-Proofpoint-ORIG-GUID: YGRb_pSEKxU7oXsSZZChwahUgetimfAw
X-Authority-Analysis: v=2.4 cv=Ds7Da2/+ c=1 sm=1 tr=0 ts=6b209193 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=rb3lal8luiK_P-bRNFcA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: YGRb_pSEKxU7oXsSZZChwahUgetimfAw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 impostorscore=0
 suspectscore=0 bulkscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150003

An AEAD source scatterlist can extend beyond the programmed input, for
example into space reserved for an output tag. sg_nents_for_len() counts
entries but does not shorten the last entry. Mapping the list in full
can therefore send excess bytes to BAM and stall the request.

Build byte-bounded source tables for separate mappings and derive a
bounded input view when sharing the destination mapping. Include the
input tag for CCM decryption, where hardware consumes it, and exclude it
for authenc decryption, where software verifies it.

Keep the prefix view in a separate owned table: CCM associated-data
preparation can already use src_tbl for the parent mapping.

Also bound zero-AAD in-place CCM decrypt input before assigning the
source and destination lists, and reject nonpositive source counts.
Treat zero from dma_map_sg() as failure and release all owned tables and
views on completion and on preparation or submission errors.

Fixes: 9363efb4181c ("crypto: qce - Add support for AEAD algorithms")
Link: https://lore.kernel.org/all/sashiko-outbox-242400@kernel.org/

Signed-off-by: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>

---
Changes in v3:
- Initialize SG metadata; own AEAD views separately from the CCM parent
  table.
---
 drivers/crypto/qce/aead.c | 140 +++++++++++++++++++++++++++++++---------------
 drivers/crypto/qce/aead.h |   2 +
 2 files changed, 98 insertions(+), 44 deletions(-)

diff --git a/drivers/crypto/qce/aead.c b/drivers/crypto/qce/aead.c
index 4a724c3d45f3cae653b4e1bcc37852265e6a5eb2..99c7a2ea68b98d694351634cf46843d5257863d7 100644
--- a/drivers/crypto/qce/aead.c
+++ b/drivers/crypto/qce/aead.c
@@ -48,18 +48,9 @@ static void qce_aead_done(void *data)
 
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
+	sg_free_table(&rctx->src_view_tbl);
+	sg_free_table(&rctx->src_tbl);
+	sg_free_table(&rctx->dst_tbl);
 
 	error = qce_check_status(qce, &status);
 	if (error < 0 && (error != -EBADMSG))
@@ -291,11 +282,40 @@ qce_aead_ccm_prepare_buf_assoclen(struct aead_request *req)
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
+	if (rctx->src_nents <= 0)
+		return rctx->src_nents ?: -EINVAL;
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
@@ -305,17 +325,11 @@ static int qce_aead_prepare_buf(struct aead_request *req)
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
 
@@ -327,6 +341,7 @@ static int qce_aead_ccm_prepare_buf(struct aead_request *req)
 	struct scatterlist *sg;
 	bool diff_dst = (req->src != req->dst) ? true : false;
 	unsigned int cryptlen;
+	int ret;
 
 	if (rctx->assoclen)
 		return qce_aead_ccm_prepare_buf_assoclen(req);
@@ -335,15 +350,14 @@ static int qce_aead_ccm_prepare_buf(struct aead_request *req)
 		return qce_aead_prepare_buf(req);
 
 	cryptlen = rctx->cryptlen + ctx->authsize;
+	ret = qce_aead_prepare_src_buf(req, cryptlen);
+	if (ret)
+		return ret;
 	if (diff_dst) {
-		rctx->src_nents = sg_nents_for_len(req->src, cryptlen);
-		rctx->src_sg = req->src;
 		sg = qce_aead_prepare_dst_buf(req);
 		if (IS_ERR(sg))
 			return PTR_ERR(sg);
 	} else {
-		rctx->src_nents = sg_nents_for_len(req->src, cryptlen);
-		rctx->src_sg = req->src;
 		rctx->dst_nents = rctx->src_nents;
 		rctx->dst_sg = rctx->src_sg;
 	}
@@ -397,6 +411,27 @@ static int qce_aead_create_ccm_nonce(struct qce_aead_reqctx *rctx, struct qce_ae
 	return 0;
 }
 
+static int qce_aead_check_input(struct aead_request *req, int mapped_nents)
+{
+	struct qce_aead_reqctx *rctx = aead_request_ctx_dma(req);
+	struct qce_aead_ctx *ctx = crypto_aead_ctx(crypto_aead_reqtfm(req));
+	struct scatterlist *sg;
+	u64 dma_len = 0;
+	unsigned int expected = rctx->cryptlen + rctx->assoclen;
+	int i, ret;
+
+	/* CCM decrypt consumes the tag; authenc verifies it in software. */
+	if (IS_CCM(rctx->flags) && IS_DECRYPT(rctx->flags))
+		expected += ctx->authsize;
+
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
@@ -408,8 +443,15 @@ qce_aead_async_req_handle(struct crypto_async_request *async_req)
 	struct qce_device *qce = tmpl->qce;
 	enum dma_data_direction dir_src, dir_dst;
 	bool diff_dst;
+	unsigned int input_len;
+	gfp_t gfp;
 	int dst_nents, src_nents, ret;
 
+	rctx->src_tbl = (struct sg_table){};
+	rctx->src_view_tbl = (struct sg_table){};
+	rctx->dst_tbl = (struct sg_table){};
+	rctx->src_view = NULL;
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
@@ -450,21 +492,35 @@ qce_aead_async_req_handle(struct crypto_async_request *async_req)
 
 	if (diff_dst) {
 		src_nents = dma_map_sg(qce->dma_dev, rctx->src_sg, rctx->src_nents, dir_src);
-		if (src_nents < 0) {
-			ret = src_nents;
+		if (!src_nents) {
+			ret = -EIO;
 			goto error_unmap_dst;
 		}
 	} else {
+		input_len = rctx->cryptlen + rctx->assoclen;
+
 		if (IS_CCM(rctx->flags) && IS_DECRYPT(rctx->flags))
-			src_nents = dst_nents;
-		else
-			src_nents = dst_nents - 1;
+			input_len += ctx->authsize;
+		gfp = (req->base.flags & CRYPTO_TFM_REQ_MAY_SLEEP) ?
+			GFP_KERNEL : GFP_ATOMIC;
+		src_nents = qce_dma_sg_prefix(rctx->dst_sg, dst_nents,
+					      input_len, &rctx->src_view,
+					      &rctx->src_view_tbl, gfp);
+		if (src_nents < 0) {
+			ret = src_nents;
+			goto error_unmap_dst;
+		}
+		rctx->src_sg = rctx->src_view;
 	}
 
+	ret = qce_aead_check_input(req, src_nents);
+	if (ret)
+		goto error_unmap_src;
+
 	ret = qce_dma_prep_sgs(&qce->dma, rctx->src_sg, src_nents, rctx->dst_sg, dst_nents,
 			       qce_aead_done, async_req);
 	if (ret)
-		goto error_unmap_src;
+		goto error_terminate;
 
 	ret = qce_start_dma(qce, async_req, tmpl->crypto_alg_type);
 	if (ret)
@@ -476,17 +532,13 @@ qce_aead_async_req_handle(struct crypto_async_request *async_req)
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
+	sg_free_table(&rctx->src_view_tbl);
+	sg_free_table(&rctx->src_tbl);
+	sg_free_table(&rctx->dst_tbl);
 	return ret;
 }
 
diff --git a/drivers/crypto/qce/aead.h b/drivers/crypto/qce/aead.h
index 5e923db889b2f8bf625285b4c29af1bdd1724738..04a7e6ae6b4f5dc7a6780896b95dbdd42f70f983 100644
--- a/drivers/crypto/qce/aead.h
+++ b/drivers/crypto/qce/aead.h
@@ -33,8 +33,10 @@ struct qce_aead_reqctx {
 	struct scatterlist adata_sg;
 	struct sg_table dst_tbl;
 	struct sg_table src_tbl;
+	struct sg_table src_view_tbl;
 	struct scatterlist *dst_sg;
 	struct scatterlist *src_sg;
+	struct scatterlist *src_view;
 	unsigned int cryptlen;
 	unsigned int assoclen;
 	unsigned char *adata;

-- 
2.43.0

