Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796093713;
	b=LZJwNymUJOukG/R/JBK9Ao8j2btsKEJDwgy+ihaPvRdycyKC1WU9qMby3Jt4DUlOw5gY
	 1ffi6OVZ3vsMgn6fbRbU9r+tFWaRsFqp6JdQEtzPPMQyEnu3cAeITVQ3rnSkRMVwJO4gX
	 GqdcfSmuwdyNN+Ew1x69btxQcLvFk57kyJj+8gDGFNiOWsa5PIAjP/NWtg9kvxw0XBVs6
	 MmBiIJKw/6p4NQqY6yuqfVNA4/6YG7LOoH0ELvUVxafV1X2g1rlkyHBemtjWh5A64h8XJ
	 b7mnnz2v2V9gZYfBblpePeOK3BMY2SSeXh/1HASDvmpmcX2YLpzFmM5xqXse1drHncg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796093713;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BnTwk6zexg1fTeMTSCRT/YdKybzcdo6ownFMZ/0SSuI=;
	b=SoEPYvity/2v3+0OnnjAIPgeIJzcHILt/WQl4vN8QsLMtW05fQ9W/25AGy3TstK0DsUI
	 bbPA0Y6hWSxDnuu1rNvSXN9ylbQlmNnlcHfRWSna7MgGHQ8t/yaAR18PTvN0B5GadiC+P
	 GfR6SBXHfqvd7NL8o48l1GYTUsQnAuF3DAgx7KXMl2ltOPkP4Vkggy4Mg95S818wNAGtz
	 Kg75G5w2XR8Bokb59BVT0Q+a0Asx/gwTc10EIj3bvECQx1rHgXIhDvuF0FO9daGLK4sEN
	 bfWm+0yqUVxVqf7QeSqKWI/+iFtoX5Qha9J843DByra4sepWY1pxOTsPgKQeY4kW78A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NQ4BR4tH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="MzVw51/e";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02D88606A32C
	for <linux-crypto@vger.kernel.org>; Tue,  1 Dec 2026 02:55:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02D88606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NQ4BR4tH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MzVw51/e
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12KvVf2580267
	for <linux-crypto@vger.kernel.org>; Tue, 1 Dec 2026 02:55:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BnTwk6zexg1fTeMTSCRT/YdKybzcdo6ownFMZ/0SSuI=; b=NQ4BR4tHj+V9TzsX
	9OvYyUflAUukRildT4z+HqoCB7cT2hVtl8hLoPhMSATKh5fAA0bGJaSNZDAe+mk5
	JSlVepclk3ajP72u+LHRyZNC5o8/ZEsNh9bKVMMLcSMqqU+UhUJ/Z1XNi/uLtem1
	oxSEhAwswIZZM2UBDkzUkLQ/8phIBMUJka/CNK3AQBOiRg0s7Q9Fo7/8QWglX7Ju
	B3k+FKkMNP7yhvLGA1b/r+fC4jianDasu738Y/u6DtvJElMuBh6h4CNZU/LkOwDn
	ggxiDpoFN4hAjd8jgpHf+Jiqg1iiH+btxbj6CELLDAMkfSVHj0scL3E+e5Jj0ZML
	yQ2XYA==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9cd3j8hn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Tue, 01 Dec 2026 02:55:11 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cd5ca3840c5so10798168a12.2
        for <linux-crypto@vger.kernel.org>; Mon, 30 Nov 2026 18:55:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796093711; x=1796698511; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BnTwk6zexg1fTeMTSCRT/YdKybzcdo6ownFMZ/0SSuI=;
        b=MzVw51/eEILoY0d2B9RZ/e25xTkIO+UhlKY+WvkQpbQRv+ozqz/8sQPf2YLabJh825
         tLH/gdGm6QPLw6nDogsJxNO8DuAuKAwBzzir1luM0TnZcgYeO2Zjt6oDfr6RJcdb6aO0
         GGUHBc/NFgSAKccwU2LD+EcJvMqWtsZ0j3YiDZJ69h10J1T7oa9/g79VSKgC0Qi/LJW4
         5zH4WMJPGKgrs7hhySr3VltgHa7RCzc1Y1VaS4TR4Yc6D7KJ6b4E8lDWCtbTd6fN6Rip
         OmW9qVwvrd4wwqcngCd4l4QQwg1H5ZDsi4bVThnWLluexwQ94vnXZuzH/JhLpran/La5
         LcVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796093711; x=1796698511;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BnTwk6zexg1fTeMTSCRT/YdKybzcdo6ownFMZ/0SSuI=;
        b=wX8z7tm9rdb//bfc1lUF+aItsERCZPjHEuQOHhxlE4Eidbu9a6v6wheHtU0uPwJo3c
         296+Lk8tj13yCbQq7CaP7JoUw8FqDO6pNr0nfJ+rQ2I4KoEhUIVLs0Bv3qyvhMMcshnW
         U7XykRU2QhQOHnVGtOhk/WR9mAZg39wwA6UBaTH/K6dIp64E4DiUhe4K9flJtw9N96u1
         weV1ub2eXx3cQfMPO0A7E4RSI8Xs+T4slaimRYquVJ9tHDzsGGQpLT6/ewGVhcX+tATo
         3avLTRvrav1a0feucU9kWkNnANwKASwDBQOgvq+hfVYdANpgxYAiTLDDGlUoruHd9Mi/
         K+oA==
X-Forwarded-Encrypted: i=1; AL+hErEdtjrmiENbvNM4BADNPgr2LB0dfYMIwkccIClWocLrNzo/q45Uz+otUXsi6RjIj8oXD8JGHF6Y5NcOTro=@vger.kernel.org
X-Gm-Message-State: APuU4Z+LB1LYg3jXoH00wyRsCEHkQq7WzYCUZf2oef7QsIs2YU4J7BpN
	QsP8WvF+5kDslpCEabcc0sAo6uLuz0Z2m/NaZkN3GHzUE1dXTS5KO7PaQB2sE5b+gYZ4fta7kiy
	F2TNbdWa/AKCdJLgkPODzqqGBbgewDcg56ITc7eVr0FmqF7Ell2P0xK2ZLjotoTAxB+cegyXFB4
	hlLw==
X-Gm-Gg: AZFdTZdzcS+QsFji3caUvOxvcTS+vQKuv4ok6g2KxNKZ0uqHBEeEDLIBMRJrUmoiaDR
	hRasxxPTAh0SIHYCFlxaq/91DhPB+TVkc/+mgbZq+L1V/9s0jQTDHFngBForlA3VMJ4ZNcYV8Pc
	se56z+yx39zcs+kCU04eosXqBiMmFPeqtR9Xu//5xnswgwsdjanuepsJ7gj5rd4VokgrV5hU+KB
	iLoDg1WHRzoFU0maTS3pKCbKaLh86n5r9/AJ5XyUiAkR7hrfElhxTctU8NG3os8K2TeWb5t2OES
	oEyCGUzLN5/Gm1MEOHVcEc846hY1M0TH3lu23eZSG3SaopGVXuUhZOaAwP1FUJn12TtZHZHIpw6
	2GkRb6GF5wnMAuaI0i3ZDHehYwAULvFU0wxgABFyGOvxy/Ftl9comsM7yZVJ/2VZuH2BRBmrzh5
	BjHgYIliyrnsGH9GJrDNOyRUPXFpOLciexTz80N0rpm9w61ek=
X-Received: by 2002:a17:90b:2d8a:b0:3aa:6b5d:a00a with SMTP id 98e67ed59e1d1-3b41c95b7femr36928167a91.53.1796093710786;
        Mon, 30 Nov 2026 18:55:10 -0800 (PST)
X-Received: by 2002:a17:90b:2d8a:b0:3aa:6b5d:a00a with SMTP id 98e67ed59e1d1-3b41c95b7femr36928139a91.53.1796093710219;
        Mon, 30 Nov 2026 18:55:10 -0800 (PST)
Received: from cse-cd04-lnx.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d639fdsm58249565a91.10.2026.11.30.18.55.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:55:09 -0800 (PST)
From: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 10:54:51 +0800
Subject: [PATCH 2/4] crypto: qce - Size CCM decrypt output DMA for the tag
 length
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
Message-Id: <20261201-codex-qce-dma-bounds-upstream-20261201-v1-2-c15d01b45bce@oss.qualcomm.com>
References: <20261201-codex-qce-dma-bounds-upstream-20261201-v1-0-c15d01b45bce@oss.qualcomm.com>
In-Reply-To: <20261201-codex-qce-dma-bounds-upstream-20261201-v1-0-c15d01b45bce@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>
Cc: linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        Wenjia Zhang <wenjz@qti.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796093702; l=3140;
 i=wenjia.zhang@oss.qualcomm.com; s=20250717; h=from:subject:message-id;
 bh=bE4TcBP54qe0Ci7CMGXy60BO+l5aKFrpS6TTtZU6RyE=;
 b=3Yp8wNnCljA5EBGjPKc1y5g68h4xJ64gajxgxa/brejZsJof437tbwLg1RvhItn7iNtJGCIbM
 WOD6hsMvWnRC3Ury5wZKX4jlAuP+cQZTfYjzf6X+O3zI2BgHcvgLRCZ
X-Developer-Key: i=wenjia.zhang@oss.qualcomm.com; a=ed25519;
 pk=Of53/+6KgVgPh1R/xUMTbXVCnBiHTmHby8ySh2ShLtw=
X-Proofpoint-ORIG-GUID: qd_8dfxl5TKm9y_z60snLD2fyqAI7C1l
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAxMCBTYWx0ZWRfXyzY4ygfAx17b
 tcz8H2T0A9MbtJ4c3O15xgSCe948mInxOPKL2Ovkqx9iuk0xzaEZmgwlWy6DkFqRs9iPvkDxuIK
 MB8MqTjnJr9ia7mG8j+MPOy+oR2gR+ACYqkwoUJ5MDdz+VfZEy0bLYfpWCB8B70rtwgJooaqtp6
 hQCfX0jU6maTcMxPIN3by7nT2Ln95JmYwgfGLH7teSc+e+nQic4Dn/1oB2GE7owKcvGjN8hSN1s
 pxLAWVuJbMjFfcg1F/UGltj+NqSWqerYgjrGy7joBUYZIdgRocZ1rNlLhJVnSZb+I0m0jglIsCO
 Lp5tpoCvQVGb3DeUamafbtnrWf2FFsBTK61HMBY/VP4C21pXni6mJB0AejRKTBhTcQt1Tc/S/+w
 rUkbqnNhgGNRdqW2CzURBQMWCjdwsHGV2G6vtbIlQKvADul8xrrY+y3m6vIs9D+F17v/zont5Sl
 7H6NCzqb/zShdEe6B9w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAxMCBTYWx0ZWRfX1ONgWwstqmIJ
 iOVRgNSFRrA6qhPNZO3M+OPqSepB2SeM/LYj3QUNXMf+gcbLbsYn/ZBTYFIfueSabrFx5QVvyZC
 TB/zNlAq97d8tUTyPIjUn775mHZfeZg=
X-Proofpoint-GUID: qd_8dfxl5TKm9y_z60snLD2fyqAI7C1l
X-Authority-Analysis: v=2.4 cv=HIhWhYtv c=1 sm=1 tr=0 ts=6b0e370f cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=l_0Z3Y5HjrFfwe1QJvMA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010010

From: Wenjia Zhang <wenjz@qti.qualcomm.com>

In BAM mode, CCM decryption emits the plaintext followed by zero bytes
equal in length to the input authentication tag. The driver reserves a
full 64-byte burst for that tail. For a 32-byte payload and a 16-byte
tag, it requests 96 output bytes although the engine produces only 48.
Output DMA then waits for bytes that will never arrive.

Use authsize for the CCM decryption tail instead of QCE_BAM_BURST_SIZE.
Keep the burst-sized tail for encryption, where the generated tag is
padded to a burst boundary.

Validate the total mapped CCM output length before starting the request,
accounting for formatted associated data, the payload and the
direction-specific tag or padding length.

Signed-off-by: Wenjia Zhang <wenjz@qti.qualcomm.com>
---
 drivers/crypto/qce/aead.c | 39 +++++++++++++++++++++++++++++++++++++--
 1 file changed, 37 insertions(+), 2 deletions(-)

diff --git a/drivers/crypto/qce/aead.c b/drivers/crypto/qce/aead.c
index 793913b33da6fc01f96a1e7612807f5e5d413439..6d7844e82ab03022594cd3a95f447f69cdaeea39 100644
--- a/drivers/crypto/qce/aead.c
+++ b/drivers/crypto/qce/aead.c
@@ -91,9 +91,15 @@ static struct scatterlist *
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
@@ -436,6 +442,29 @@ static int qce_aead_check_input(struct aead_request *req, int mapped_nents)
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
@@ -507,6 +536,12 @@ qce_aead_async_req_handle(struct crypto_async_request *async_req)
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

