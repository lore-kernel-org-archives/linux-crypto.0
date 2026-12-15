Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797296522;
	b=D3yGBl4u7q1GH9eP1l6NZhdo5mNBuSTvslPYZNq0tKApbzh/4bUUqmZE49KT1ritOi3P
	 3s9GcwpOFXZTA8NP8ILmSJk1K8Omkz1K8IdY7c5AGnkzZ/CziLLNZrHZ9ogxL0EGh7peP
	 X2js5vqvgRJ/uyNQsxANsNP9uqKz/k89cGKoWj19rvVkoV5wjedysmH/5cY+xXwndfVux
	 8GeO5V6UgvZjPHHZhOXgkPdPhTlSJQpo/EDh3WT1iSuZJOv+iH09h3lCFHtSuUbdE4HYm
	 VgfLtAR0uL8pgJWqud7O4rfVc1gpAnBw0BWdnU496db7Fi4gCR3wtLhALQtiD1y7+lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797296522;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=61VDUxqbQ/wtFIRRLpcII2lIeDBpfNq943uQx81l8uo=;
	b=SuiGaBqvjtwEYE7B2SXTrDalBz1l26/mJEDCPs/6jyDGRp0t/b5h8pwuhuPxz4Hozi1i
	 qOBlvGy/Ie2jFy8W1w8sT66qdQCJmJUdTLo6J6/veWSRHDqXsFpOAXpC224UVIbomvoSy
	 CVQXYmpiDB24TTDlyNl17V1ddc39R4kpQ+m1YxWxJTQ50+BmDm5Es2sIB9NqQAYh7J8QV
	 jVG25riW9X6T0FPbScDuBspK+tkF5uyVj430ub91M4jaCNToLdC1vGPmZRJUcn9k8FT37
	 Drxb1dXzkRk5CyTycgfUnp59uGpJbhedcRWXWN3Gg3/QQFBnOgJCjIo2KIGExuKVg+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="k+HuA/Q8";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gLxkytWi;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D03C8606A322
	for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 01:02:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D03C8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k+HuA/Q8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gLxkytWi
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEN6kBT2387504
	for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 01:02:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	61VDUxqbQ/wtFIRRLpcII2lIeDBpfNq943uQx81l8uo=; b=k+HuA/Q8eh3eUr34
	1zEJs2/yQjVsF/6DXEmDc//o4S+P7HdqEtfZSt5GSJEVR9qF8qAy0GcNPz1nGQp0
	4rTFMyxJYGmjP+0dYne93D+8HrbjXE9VjpxIWe/eWmmMRsSTQSY/T7wIs0psz7qK
	ut3hck02cDnocNlKUBRO4+A2qsIOVr/yuCWW8Iaj0+YtaWfH2GywJArpq1+7TSLz
	mpfgq56n/XzqZ7vWzsdR62kn3jyXFvSf4XXsWJZG2Pqjqgl/myVLLOXsLQAc9PlU
	LiKU75cskUwqelkdfcUGQjzjYoe/p4yWGqRvJM0q9lIVUIU4mCLAnC3x1Tnjn68S
	SwFZQg==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcxpknt5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 01:02:00 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e798e36558so133690b3a.1
        for <linux-crypto@vger.kernel.org>; Mon, 14 Dec 2026 17:02:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797296520; x=1797901320; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=61VDUxqbQ/wtFIRRLpcII2lIeDBpfNq943uQx81l8uo=;
        b=gLxkytWi5ez8iQ/f45ovm0xu9seVtnjNqJixoscRIXae3PDjfRZv9LyyzRsMD5B9+q
         FcJNZWTHCT2mjlWtpxpVvI/W94ko/bwreysioVDVN5M6PAlWAlTddH4iIjb/6zK/TRQf
         0J11CBC4vNp2f3//LvIIh6LH7X5yluAM3vzj3uV/3ASMnv7uv0bYwreEFu/1yLf6WUuS
         HW7rKqAvYQN+cZHm/j0u/B14+DK2iVXFnJfEABChNIieDHrCOmja3rIqbWgqugWp8kry
         wvNZEKQNyCJTnySVvEBs0CytVLAkUTflhwcxmvNBCj/IpwJZhQUuyQuQPwAPba13+raw
         zJeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797296520; x=1797901320;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=61VDUxqbQ/wtFIRRLpcII2lIeDBpfNq943uQx81l8uo=;
        b=uY9jUUAtF6U96WBcjmukzVsnZQ430Wel0EP4s4+OSEnU8tGo1/Otq1UneaVf3Sv8ll
         OEBkW1Ccwb+Gj00cujKWi9jiUF/hR/zAekdIJCus9IFzZ9XU1+y20ZjECHKzshy/Aq1c
         H8VRcODwTzuhugcjcuz/GmrzSLivGgUv/98qNVAaJ1VT3IBv+7BOini9bIrktpNpidLg
         cq9Tx9zK3Gtp2Bp2QqjTEeXvMBMHcoCm3+R0i7LQzEZG8pJ50YI9JRnxb2Y+J7tU+5wX
         hkT0/APBcvvKZkShgoYDvfh594LD3fMfn+9ZwK7N5D2TwahO5J6UqC4E4tPZRFvJPz95
         Aapg==
X-Forwarded-Encrypted: i=1; AL+hErE0EVK87T32c7S5oj0eU3c/zTkot5DIpvUliEoPzzkPVjLM451Aklet8qyL3CupsHnJmLA34Ya6NQGMTBY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFubskzOOUzfAmJOTT/yBnA4wsik3vkWDbhhGGSVp+yJeibFEh
	OKNM+Gth0FrBKieSgDTTiuQaq+xafeE0i8Mw3JIfptshuFN+dU8w1zPsPIpzChLNHkZevoMIRcW
	ac5OeJtF8aveKQWQl+AjcrkrFkZl5wxikUfahFG0l79sGtjxSkE48PoXjTBtZg/OUSFg=
X-Gm-Gg: AZFdTZciqPawpX4BI6jQSKbtM6E1P24WlY1F67aRaaidL/a11nwTzcxwoyBb4Hw56xt
	g/Nx5ttZlVDuYPB0BVvJ0booGTi4nueyh1bM6xYVdMcmjQTB6R94zxl/PR9+Int2EKx/hdEH9jA
	RAMT4DeZyU1wSFvI76c6dU7uSGiDJfsYtFrB6joEUJiIo4SJY58DLoNanAP+iKT51ENWuBsxDjq
	eYXd6r+46WdWM1n+dvXQO+n0lDc4XFZJhqqu/t2EFasiI1YIeCRDp9oHJH/hqBW5gXv0z49UrWx
	ZRnPjL6EThVjUxFBPxYgmj0aCb4O8liZeP5qZFqawWjrrtdrmIy3c3B16lbBArC/PnZsNxKDK/V
	yMrlFieYSV72QtxpJ3rYiruv/FcziOwSymlJr8dwJqGOJmsqexGkbxQOa/UAV/0hnMYOArjr/Jq
	61e5sSd72a0ZQQltE7IOPsAzuFEOaAAXsj//8B4a8wtrD5YZta9A==
X-Received: by 2002:a05:6a00:ab0e:b0:8e0:647e:110d with SMTP id d2e1a72fcca58-8ef3c79022amr395996b3a.17.1797296519614;
        Mon, 14 Dec 2026 17:01:59 -0800 (PST)
X-Received: by 2002:a05:6a00:ab0e:b0:8e0:647e:110d with SMTP id d2e1a72fcca58-8ef3c79022amr395941b3a.17.1797296518863;
        Mon, 14 Dec 2026 17:01:58 -0800 (PST)
Received: from cse-cd04-lnx.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703c94sm89409b3a.15.2026.12.14.17.01.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 17:01:58 -0800 (PST)
From: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 09:01:20 +0800
Subject: [PATCH v3 4/9] crypto: qce: Configure Crypto6 before issuing data
 DMA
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
Message-Id: <20261215-codex-qce-dma-bounds-upstream-20261201-v3-4-fba1486dbf2c@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797296499; l=7292;
 i=wenjia.zhang@oss.qualcomm.com; s=20250717; h=from:subject:message-id;
 bh=3iPYddAo+GqtAkhcL3SPIHuFNfQE5Mg40M/mte2zAy0=;
 b=EWHe1UUd5/ZWbEH4BCJEjIvvAoNU2mbeaf9YMUsjpD2eOjgyHRLCys0kTodn9yScBdq7MoYyW
 Maco+ue8AAFB7WxU3l3FU44IW2BHwRr5Yua4lhw1namO93gajZ05d0D
X-Developer-Key: i=wenjia.zhang@oss.qualcomm.com; a=ed25519;
 pk=Of53/+6KgVgPh1R/xUMTbXVCnBiHTmHby8ySh2ShLtw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAwMyBTYWx0ZWRfXz/8KSWeostlu
 7QWgjtEUpOn4a0Bcx1mL8Bep+zbEIeeneJQa6ANgxDKtvLVoES7GNu1v5nP4cEHnsV+HqPrS9ha
 +a3tKlroDIIFIQ441cYvAif5PvxjnqD+3Fp8ZEk4omRvZoIq8KeUaSGpxwtb5LXxBlqIplc8KTO
 Yyq361Vbb3CuVKmM8fg24oyiB59HaCQ8UiIkN1vgnOmaRALTGIIJW2FntSzahrBNTgaw0Z4y9Ox
 F7fyMf0OYUFkS2PAwUYcC/PafXRi4sFBI22Y4M7L7tEdQ09g9FkAVq+2fohTnOIja//vlLf8gd/
 61Ln2MICvt/4vi1zKkVA5T6N6vl5WTQSqSFCUr41942lNSU7t+dzJOuV0gdS40qk0lzQSx3PM5I
 fRGbK9FBHppGlRnTAIaDi9PdcHo0waiKdNQ/D86Cq1HqwDJZwYAzqoJPolklKJ64wSAkCPezKwE
 mW4FNMNggPhtPnAnTJw==
X-Authority-Analysis: v=2.4 cv=Iv2L47/g c=1 sm=1 tr=0 ts=6b209188 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=rgNB2IEI91YOPkGJ5DoA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-ORIG-GUID: bYWNCOo86EdfSpfMtYJ7tVjXfuVmHO6F
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAwMyBTYWx0ZWRfX4el26Rx97PxN
 66u8zwD+eRN4Owvmog3K1mVcTM89A1WieDY05+6dd3R24mEQi78I0GeJR57i99qEuG44l8bqsU4
 +ocsaf+dQADU57rZRhFNR+5hShdVDpk=
X-Proofpoint-GUID: bYWNCOo86EdfSpfMtYJ7tVjXfuVmHO6F
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 bulkscore=0 phishscore=0
 suspectscore=0 impostorscore=0 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150003

Crypto6 requires initialized BAM pipes and programmed crypto registers
before data DMA is advertised. The existing request path advertises the
input and output descriptors before qce_start() programs the engine.
Changing only the data/configuration order still leaves the first pipe
initialization after the peripheral configuration.

Initialize idle BAM pipes once during powered probe, after version and
FIFO configuration and before algorithm registration. Runtime suspend
only gates clocks, and termination reinitializes an active pipe; channel
release ends this initialization lifetime. For Crypto6, configure and
start the engine before issuing input and output DMA. Use one start
helper for skcipher, hash and AEAD requests; Crypto5 keeps its existing
order.

On SM8850 revision 2, the combined initialization and ordering changes
allow the full automatic selftests to complete. An ordering-only build
boots but leaves all eight selftests pending for 600 seconds; an
initialization-only build does not reach normal startup.

Signed-off-by: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>

---
Changes in v3:
- Initialize Crypto6 pipes during probe and share the start sequence.
---
 drivers/crypto/qce/aead.c     |  4 +---
 drivers/crypto/qce/core.c     | 25 +++++++++++++++++++++++++
 drivers/crypto/qce/core.h     |  5 +++++
 drivers/crypto/qce/dma.c      | 19 +++++++++++++++++++
 drivers/crypto/qce/dma.h      |  1 +
 drivers/crypto/qce/sha.c      |  4 +---
 drivers/crypto/qce/skcipher.c |  4 +---
 7 files changed, 53 insertions(+), 9 deletions(-)

diff --git a/drivers/crypto/qce/aead.c b/drivers/crypto/qce/aead.c
index 2065c46162c217484016021bbe3ee2f2db082e65..4a724c3d45f3cae653b4e1bcc37852265e6a5eb2 100644
--- a/drivers/crypto/qce/aead.c
+++ b/drivers/crypto/qce/aead.c
@@ -466,9 +466,7 @@ qce_aead_async_req_handle(struct crypto_async_request *async_req)
 	if (ret)
 		goto error_unmap_src;
 
-	qce_dma_issue_pending(&qce->dma);
-
-	ret = qce_start(async_req, tmpl->crypto_alg_type);
+	ret = qce_start_dma(qce, async_req, tmpl->crypto_alg_type);
 	if (ret)
 		goto error_terminate;
 
diff --git a/drivers/crypto/qce/core.c b/drivers/crypto/qce/core.c
index 8bf11b306c981d387b08c75864c8337854591cb0..60ec85d3f7785fd1fbd100ecf9284b0ac7f3beda 100644
--- a/drivers/crypto/qce/core.c
+++ b/drivers/crypto/qce/core.c
@@ -72,6 +72,24 @@ static int devm_qce_register_algs(struct qce_device *qce)
 	return devm_add_action_or_reset(qce->dev, qce_unregister_algs, qce);
 }
 
+int qce_start_dma(struct qce_device *qce, struct crypto_async_request *req,
+		  unsigned int type)
+{
+	int ret;
+
+	if (!qce->config_before_dma)
+		qce_dma_issue_pending(&qce->dma);
+
+	ret = qce_start(req, type);
+	if (ret)
+		return ret;
+
+	if (qce->config_before_dma)
+		qce_dma_issue_pending(&qce->dma);
+
+	return 0;
+}
+
 static int qce_handle_request(struct crypto_async_request *async_req)
 {
 	int i;
@@ -204,6 +222,7 @@ static int qce_check_version(struct qce_device *qce)
 			return ret;
 	}
 
+	qce->config_before_dma = major == 6;
 	qce->burst_size = QCE_BAM_BURST_SIZE;
 
 	/*
@@ -291,6 +310,12 @@ static int qce_crypto_probe(struct auxiliary_device *auxdev,
 	if (ret)
 		return ret;
 
+	if (qce->config_before_dma) {
+		ret = qce_dma_initialize(&qce->dma);
+		if (ret)
+			return ret;
+	}
+
 	ret = devm_mutex_init(qce->dev, &qce->lock);
 	if (ret)
 		return ret;
diff --git a/drivers/crypto/qce/core.h b/drivers/crypto/qce/core.h
index 4d1d8c929c0137c07b4288f074b9d49afd4a0ca1..b2178bf7f5f577ecba6620cd1815877d93f2a114 100644
--- a/drivers/crypto/qce/core.h
+++ b/drivers/crypto/qce/core.h
@@ -27,6 +27,7 @@
  * @iface: interface clock
  * @bus: bus clock
  * @dma: pointer to dma data
+ * @config_before_dma: configure Crypto6 before issuing data descriptors
  * @burst_size: the crypto burst size
  * @pipe_pair_id: which pipe pair id the device using
  * @async_req_enqueue: invoked by every algorithm to enqueue a request
@@ -43,6 +44,7 @@ struct qce_device {
 	struct device *dma_dev;
 	struct clk *core, *iface, *bus;
 	struct qce_dma_data dma;
+	bool config_before_dma;
 	int burst_size;
 	unsigned int pipe_pair_id;
 	int (*async_req_enqueue)(struct qce_device *qce,
@@ -66,4 +68,7 @@ struct qce_algo_ops {
 	void (*restore_req)(struct crypto_async_request *async_req);
 };
 
+int qce_start_dma(struct qce_device *qce, struct crypto_async_request *req,
+		  unsigned int type);
+
 #endif /* _CORE_H_ */
diff --git a/drivers/crypto/qce/dma.c b/drivers/crypto/qce/dma.c
index 90051d4b72016526e130e9fd168dbfb91924b862..866e84a4ca5823142ffc0187b4b3eb7a415a80a1 100644
--- a/drivers/crypto/qce/dma.c
+++ b/drivers/crypto/qce/dma.c
@@ -147,6 +147,25 @@ int qce_dma_prep_sgs(struct qce_dma_data *dma, struct scatterlist *rx_sg,
 	return ret;
 }
 
+int qce_dma_initialize(struct qce_dma_data *dma)
+{
+	struct bam_fifo_config fifo = {
+		.initialize = true,
+		.direction = DMA_MEM_TO_DEV,
+	};
+	struct dma_slave_config cfg = {
+		.peripheral_config = &fifo,
+		.peripheral_size = sizeof(fifo),
+	};
+	int ret;
+
+	ret = dmaengine_slave_config(dma->rxchan, &cfg);
+	if (ret)
+		return ret;
+	fifo.direction = DMA_DEV_TO_MEM;
+	return dmaengine_slave_config(dma->txchan, &cfg);
+}
+
 void qce_dma_issue_pending(struct qce_dma_data *dma)
 {
 	dma_async_issue_pending(dma->rxchan);
diff --git a/drivers/crypto/qce/dma.h b/drivers/crypto/qce/dma.h
index 74cc38f3a4eac9bca556a7ee8d7f50a56fadc7c0..e488c68a4cf7b9b1120dc29828e0eaa5934b2a89 100644
--- a/drivers/crypto/qce/dma.h
+++ b/drivers/crypto/qce/dma.h
@@ -39,6 +39,7 @@ int devm_qce_dma_request(struct device *dev, struct qce_dma_data *dma);
 int qce_dma_prep_sgs(struct qce_dma_data *dma, struct scatterlist *sg_in,
 		     int in_ents, struct scatterlist *sg_out, int out_ents,
 		     dma_async_tx_callback cb, void *cb_param);
+int qce_dma_initialize(struct qce_dma_data *dma);
 void qce_dma_issue_pending(struct qce_dma_data *dma);
 int qce_dma_terminate_all(struct qce_dma_data *dma);
 struct scatterlist *
diff --git a/drivers/crypto/qce/sha.c b/drivers/crypto/qce/sha.c
index 74cb3aa3234da409cc5c2daee2ffbf38b2d084c5..892817079d4e6328d730116a47a5d27f90f9f9cc 100644
--- a/drivers/crypto/qce/sha.c
+++ b/drivers/crypto/qce/sha.c
@@ -180,9 +180,7 @@ static int qce_ahash_async_req_handle(struct crypto_async_request *async_req)
 	if (ret)
 		goto error_terminate;
 
-	qce_dma_issue_pending(&qce->dma);
-
-	ret = qce_start(async_req, tmpl->crypto_alg_type);
+	ret = qce_start_dma(qce, async_req, tmpl->crypto_alg_type);
 	if (ret)
 		goto error_terminate;
 
diff --git a/drivers/crypto/qce/skcipher.c b/drivers/crypto/qce/skcipher.c
index 7067c4c20c1e7f8d55c2112dd91a9acdafcb9b60..14c56f082a0db177075be0402ea6ae7537e1b956 100644
--- a/drivers/crypto/qce/skcipher.c
+++ b/drivers/crypto/qce/skcipher.c
@@ -148,9 +148,7 @@ qce_skcipher_async_req_handle(struct crypto_async_request *async_req)
 	if (ret)
 		goto error_unmap_src;
 
-	qce_dma_issue_pending(&qce->dma);
-
-	ret = qce_start(async_req, tmpl->crypto_alg_type);
+	ret = qce_start_dma(qce, async_req, tmpl->crypto_alg_type);
 	if (ret)
 		goto error_terminate;
 

-- 
2.43.0

