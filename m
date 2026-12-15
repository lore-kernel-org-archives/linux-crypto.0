Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797296537;
	b=lc37aLyQE8+kdCC/ZcGNjv/3F6UIAHhht49JDtEHjzsDUHMoVGQF69nZMp1Rz8QTj8p7
	 CSpLBP1Dnv9ETihuHAgVFfxXxHzR99FKmzOuZvUZxF3MgTTgsA6xbvEChfQrg7q1A58Ji
	 F9pC3IZIFMcCnBI3cYD0cpsRwSNf3Zh/CxX3Xm6Dzdgnq5zb/LxmNfklrpej0wuFcdiSB
	 pN0PCTf7OnSIc/OfN/5+Ko/xBvCl7d04i4hhNEExbWZnNLyIzBfMonJngzMGR0RItGBp3
	 D8eUDRY94i1cCkebn7rnrE2qF0B/AJW9raj4PH1tM4n5X0j1FuVXnCi+sqiV+joXwEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797296537;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9O9aS0X0R463rQpznllP7QwVYsDW3AyqL8IZeHv1tJM=;
	b=HWCuD6GN/3JIc6lTaJNGJ4fRhAkrbsmZTXbXi8DzRI+m67g+apVc1GaCrfF0uITkOiSN
	 E9N066xC1Q9+stABw1X1S5LWaJ02jc2dT1su0u9t5hW9EqjRhIzPxhArj1s/2ft2SXkgm
	 2/TP14QCNPweoAPHGa3VewPbCOxmnscGdmqjcyYto9shr1dU7Hc3awVYt2O28NmL8Xq91
	 c32PlhV9eQEuVmJRO4M52psyfQ1Mdxobih+72LlWq/CPo6KwaGP7Oham3OUkbDu32wfYL
	 F8Etgs8vjEe/+ufmU12WSXFHfoLK2TohUMRYPFWp2Ovu/khz8TOk76W7wthzdvVPD9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RdMULsen;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Izl8ozze;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84141606A331
	for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 01:02:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84141606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RdMULsen;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Izl8ozze
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEN6Pul2386585
	for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 01:02:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9O9aS0X0R463rQpznllP7QwVYsDW3AyqL8IZeHv1tJM=; b=RdMULsentdMQzUZs
	rZlIlZotyuDbFOo9rQPPqwwypks9xj/3FNsVA8aYXWLW37mL76RyOnsGISuIKYeF
	TM0PgXehBiA0dcgHLFqEDg9OkSBCd4C4O6XOY/1PXWPiOuDPc2TiWx1zIMqecsBJ
	2qzOz+imHPfxfW8/yfnchjspSYcmF3wUg0WDS5dDA7Iu+Uhuicbekr7C2QNv5ACU
	rZgSbBqQ0QEysPsaDrNqjPnEJcBkrzI+q1jhxTN1rGshg88LblNsQWtdo2DwQanz
	w5goqQMU5mCkHVoufvbPf+wPM0o2lJwttLpstVpvmYryU2tDiEijAVQpfyOlk79e
	nRT4+g==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcxpknv4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 01:02:15 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e0f756c8d0so189257b3a.0
        for <linux-crypto@vger.kernel.org>; Mon, 14 Dec 2026 17:02:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797296534; x=1797901334; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9O9aS0X0R463rQpznllP7QwVYsDW3AyqL8IZeHv1tJM=;
        b=Izl8ozze1/vs9KO4nJ+DLEMIpxk7GbV7VOPV5mkJZ1aTsl+c+PKNh9g0IgOsI7fbdV
         lTFeclIjJYxxPEMpai9K2obVv3KnFV7Q2DipHDX9iBJIlGIyFoHNHshPHDEvVYqzLYU+
         tm5REXnFly407KXBXG9SAUKCzlQta1EVIKLaFqnn/RZp2X/8IG5wZxN41zudOF0PBuDy
         /uJ9DdN3efuLREBGk7Jz2CZSH1em5zxBjDmX+BSKS80nqhyQe3c2qYO8p6cP0DDwHDez
         Ys13jcUabGZ2PNsCY4qdwBkqv2mGTqznCGCOHucGGu2PNGMIZFYCykm4bRXIOT2aaRPB
         9rKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797296534; x=1797901334;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9O9aS0X0R463rQpznllP7QwVYsDW3AyqL8IZeHv1tJM=;
        b=PxulDAB7DJ+/kSmFzJWsfnVqbAYJ9V/M2lBwEqc4cetTI1tuO0K+lcnfuGeaDiVnT+
         We8/kxj9VHipFN/lMjvaFtOVrXgXA6HUQM3DtrVtU7Lexqf8CV08O7UeN/MW2UKhMz1Y
         s+aotHAziWTls4gzW6GLk53g/Co+q1M5rSJ7BKd1itsEmITbnPhiJFr9knkPeqDBYaRG
         tvtgVryFNOd+11jRSr/okLE6X+2YQXd58F9L8LrimYifRvY+EtRiXG0uHOmPhLwqV2Q3
         HERqfO1nJqgQ99+3iF0h70Q+nMRGBpyob/dOYsMMbCIacKIR4Dqjn3QGchRseCYzsWkd
         Wm1g==
X-Forwarded-Encrypted: i=1; AL+hErFvAZD0Bu+Ov2LbOe2J9TUhKeosiFgN0858yQBtOfuydfHbx25WrrCGUrxr37cxa6rdPqPFRCo/LpNR7/M=@vger.kernel.org
X-Gm-Message-State: AB4q+uHcjJpxAwXkd+eHcr4SCs821n2gPg/QP2kcPgL6MWcvf2IAlpMz
	XuhOs6UzdwfjIkmrcpb9JeshmjNBjk10ztxw9q8INLrUjhCHo8YRar1dqYosbdR7v9RRF0I56ym
	GRQR3UAOhgvMMvkp4Pk8T7uI4i3Y10Li8MGaYskESX8sLWs3DznKmOY6ZbuFRfd5O8kw=
X-Gm-Gg: AZFdTZcLACaZntciRES/7EHy9/ONecEf/3Dp0O3Yfy3qoRAPWEhNN5PHX+rMoDVr8bp
	7e3y7NJWxIp4YrbQKqPT2asopezkiOqrxUkQZ5A8/6qlFPMXNfddcUykbd90UM3xEqW4C7a5laB
	msmNlf4lN6UpnAz3NV6dBmhET7heuufiQNaP+mlWXg5QSPn8K8hcjzm7j51wEzi6iazDR3dcJsf
	Wg7KhkkNqdvlzpfJlTCofzaEncfg4U3UKkJmO01pCZKHtZYWHStFyBc6tPK1Mm3pKKtEVWzoyki
	od94p71VwKb1KKpP1dp81ZD/K+CF3NOC8TNN5gwk9KSpWrVwzd90t+px4uh5zV7+S5mnx33Q82A
	q6OUasY7oduwuPJCwEKiydt4+iiJZaJwGToAHbwdGYMWXEaG4PGhhCBjD8odzpeV6Yom+wxaqaQ
	q2AWpJsqDvIEcy5BjClsSec57hVS9MGaMrelPGQMV945yRZW8ROA==
X-Received: by 2002:a05:6a00:414c:b0:8e0:e24c:85a9 with SMTP id d2e1a72fcca58-8ef3c885c04mr374453b3a.14.1797296533907;
        Mon, 14 Dec 2026 17:02:13 -0800 (PST)
X-Received: by 2002:a05:6a00:414c:b0:8e0:e24c:85a9 with SMTP id d2e1a72fcca58-8ef3c885c04mr374431b3a.14.1797296533313;
        Mon, 14 Dec 2026 17:02:13 -0800 (PST)
Received: from cse-cd04-lnx.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703c94sm89409b3a.15.2026.12.14.17.02.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 17:02:12 -0800 (PST)
From: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 09:01:24 +0800
Subject: [PATCH v3 8/9] crypto: qce: Size CCM decrypt output DMA for the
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
Message-Id: <20261215-codex-qce-dma-bounds-upstream-20261201-v3-8-fba1486dbf2c@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797296500; l=3201;
 i=wenjia.zhang@oss.qualcomm.com; s=20250717; h=from:subject:message-id;
 bh=5FgNwG9SHQXJdGh/MO+WuNLOALI22zphu+mz6NJniOs=;
 b=Oj+3hXKQMGVjFXi49VP1obLohIyx0EZRb4KNuK9EhzKlv0PBt1cG5Ixb/lxCwybO0vEBu2Ap0
 9oYTjrvYFiQBFw/NgZZIxjHg8kJq+yAFiCVqBXG7xRL6/OfR06ZZ2IG
X-Developer-Key: i=wenjia.zhang@oss.qualcomm.com; a=ed25519;
 pk=Of53/+6KgVgPh1R/xUMTbXVCnBiHTmHby8ySh2ShLtw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAwMyBTYWx0ZWRfX4RksjnznVPBR
 J1+D2+rupUJ1AP7B7XLoLuCbSzAb4HwNk6ntQFLcGsztBwHwrAI1R/sGRx1qaGRHbCOkRXXaf8b
 +ZAZFB/wb/x89PzuccI1UV6uucTsHApBkjpp5Fj71VZB6QihvSLluTHMithj7Mt3DtaSv1d1fyd
 q9QEZ4dv6KoQZKa1m6sVp+m/Fnfy/fdFtOqf3eH1irq1+2jPOTWPXMAJskz/AZ6Xh1lY8cFwGvb
 DLBAcLKEdF77bJm5TeqFG6SNKUdBaV6GXm/YHNn0QpN4buN34HJDHzCN8SnC9pWUoiWv/4xhrlm
 skbEMzNK63yC5U9vKqcM9VI2k/tFjtYxzfx1Y+h0sDQ4ToJG7SBj55ux+SsGqpy+kTInjABMj1K
 8tOeTV2QbTMjPvkzfoeywDXyD7bRC0zt2y0O/DOmcxcgnRw3WmwyGLKmokM3uiGlNtPb3BoKP6H
 MiiPCrgb7nFssO7N59A==
X-Authority-Analysis: v=2.4 cv=Iv2L47/g c=1 sm=1 tr=0 ts=6b209197 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=MSZMnWkD6AfWQVb7Bg0A:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-ORIG-GUID: eRrxFJvebIe0dkZq61phv4geZa4gC0ic
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAwMyBTYWx0ZWRfX5w5+lElfqw1n
 KvnCoNjnSgJFUJJs/Tzq6Qv2ZWrR94HYh5e+jNA6Jl7SyjMdo4MgsbM0jhZ5jlek3dAVHrs9Tqb
 jwvJ2Ke5FpUZ1eSDE8zfhZHoEfpqMvk=
X-Proofpoint-GUID: eRrxFJvebIe0dkZq61phv4geZa4gC0ic
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 bulkscore=0 phishscore=0
 suspectscore=0 impostorscore=0 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150003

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
Changes in v3:
- Remove the inaccessible internal document reference from the CCM
  comment.
---
 drivers/crypto/qce/aead.c | 39 +++++++++++++++++++++++++++++++++++++--
 1 file changed, 37 insertions(+), 2 deletions(-)

diff --git a/drivers/crypto/qce/aead.c b/drivers/crypto/qce/aead.c
index 99c7a2ea68b98d694351634cf46843d5257863d7..5da136e2de1673c4ba02804447fe1aa9ea5ca1c5 100644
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
@@ -517,6 +546,12 @@ qce_aead_async_req_handle(struct crypto_async_request *async_req)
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

