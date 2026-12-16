Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441452;
	b=SOtQ7H+7VP4NWBE4DpB1ANxY5jj38j+uoO2XPp5lE7EaXaUBpVF910cwI+1glK7pxL/x
	 Sd5ovilVRGS/fIlsLQ6VS0cXCePh7Nm7W2d22NMBkMUMrJ25kHRzQRo95I20h11XI/bWR
	 qReVOHrH1OH7Nq/6/v4/aL16hOE/H/j5hxteFJtYymBK9eAjKgnJg4+3NEsdWdTgof/bF
	 aA9Kk1lOV6IF2JP+7bL1WGAYERNpoTwmdZ/WlMUG1ZZAXdQO2vgJVPpQukIWB4N4eaAFA
	 oDqih2Qakfx7UwXUsGZGwG7ZX2GOIKn7+4WjT2VhrPeNV7R5bnyycxxT+/uBnXbSzZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441452;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=JdWumO3zGP5SR8U1y6EjSbkHEhxPq5X+MuxdUSI9GyE=;
	b=3dSBz2puiu7MMAGGXZiOZ9cgPX77Pg+YyoCDZo0Ad0hKFpGYYFWFVdHtB9+HozrQTMxV
	 9NuaSccP4T/4hCCx3k3KfmBdZxGhEZIaFTXhjh6gNfdLqXUSnSHRkycOLJUlc3g+AXJ3z
	 267iIDSErRQoVG8+GlyXL/SnJM3RpyvxrTTDrzLyocL9qta44SibY1auo7Vhh8HhAcy7y
	 J7XUYPn33rx+RETeW96Jou37+FfFTVenKe4LeAtZ2SFJf999vaKDz/yCdk4er6PIaP+Kv
	 S2h1Do5QBHLnzSw4YZs9Zqohiyj62mETQ0ew29sYTeFcJnwsweKZWWvPeqArXhW0pmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lkCMSbwd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GVuOtVy4;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DE29606A324
	for <linux-crypto@vger.kernel.org>; Wed, 16 Dec 2026 17:17:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DE29606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lkCMSbwd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GVuOtVy4
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFpHNS2594279
	for <linux-crypto@vger.kernel.org>; Wed, 16 Dec 2026 17:17:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JdWumO3zGP5SR8U1y6EjSbkHEhxPq5X+MuxdUSI9GyE=; b=lkCMSbwdGxcBxyKE
	jbAp61XZo/ceSjVCgnxwmPxiAmLhyktdfhyz8COJEQjuIU5oiJIIq2mjttWym+3S
	GZg+2ErjfXh3PKkDu8D43wXpUPCTMRHtgxNbVwc5YFW9E/sIHuWjhSo5NqZhe+tz
	Vh+6Wf+aLNvo8gLUvZEe98BbfR7m0lWprPRlrQUiw32g7Nserq5OQWn4sQhCoQq+
	nAdfTuVjNOfKm3xmM5QsUFhLAjCwH0BudgWOy6+gkujiALFw4E8/yaUk+ybAsGtr
	Y8X0f08JFmz2n3l/SCmmWCwhPP7HV07fLdQf3q4hVQm69H+4kaPad0uMu434ge6j
	S+aI1A==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhhjkmhs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Wed, 16 Dec 2026 17:17:31 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b456fee3b2so2414439a91.1
        for <linux-crypto@vger.kernel.org>; Wed, 16 Dec 2026 09:17:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797441451; x=1798046251; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JdWumO3zGP5SR8U1y6EjSbkHEhxPq5X+MuxdUSI9GyE=;
        b=GVuOtVy4D9JaRjr9bI8Xbn0gKXVHViHUS0cvObFVrRGSctTw9iWXUgtVlW1nsOnaAC
         6aYH1CWDykPXQOcuZ9AZF6V8FzHjtH/ntdHB14jH4eSJ6kHh5MtgcC4s/xVFfxpsoTjP
         pqi1q3sbTJgCYW6JNT6qkpK8cHubu/hZTNYhpwEDN5c1cHYAp3YLxe6KyhNFS4nbvexl
         A/GjcXmufUF90hgsBqzGZwvhLCfxqw34NHDhxshgmkL/49jAidR/1jLq1/yQG3DbfT4T
         a0UOZZwBdPMAGzUp0FjEuzrYCJpPQrrXoOl1+geQNNgehJ+eeONw066i5tSKXkbFUo3e
         Kxxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441451; x=1798046251;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JdWumO3zGP5SR8U1y6EjSbkHEhxPq5X+MuxdUSI9GyE=;
        b=f5+xuDJM/JMBWssXzMvSMxp6O2JFvCubjc+z1GExNuXDG732pSdcPAbinCfZEGR38n
         kV88TFCnFYy6Wjib5UvaGqhaFekJyKDRPWvDlOpASpa83lhOs4361HFJgYjHCn7DaZ78
         Aid0gBem6zKoAmqorTFZ+W52LFWe84lt4NcYGd18GlTv1cqyhX8KAWkjY600mWQmViyH
         pcAx1ZBLPAMvINDibzOWTzVZowVVoD7zyIb1hdJdLt34HH0UA66EN2jrNoG/efeFKI7C
         vYfhm7f9Xz/k35iMkv0ynm0CnRnqIkHjXclU4FUVPUpqWKXecCfoLl+z/dMEDUn5Uhns
         B0GQ==
X-Forwarded-Encrypted: i=1; AL+hErFnm7JMATtfkrawUhSr0KyTNn48bjEbW6VJMRJdKNJI8tDL/VmifXRlCgi/4QCwZiBfZ9ePCur4Ibc36xI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPkDwMyNc+LEA8PqEvPQg03RbD8emdP9SpMaEdh0BJPl5JLHkp
	b83P8lwqIHHTN1YxxVpe1KZ5dajlwONRQbNhzhGyK9Yeo60UrclosSR6zvi15zbKknHeLLPSlFw
	1HkL1xhkQR/ymdbuhxdkq1HbK/t1GP6UF/J8ROBS6TQT4AtR37R4cOsMFyEtipUvg6fo=
X-Gm-Gg: AZFdTZcAIDHbUIYF72e4XBA7V7tVhsGXxRSdMNcmayzMA8OTXCRjcLly/7X2bS6UXrQ
	9bEKvmFWlL5Tdpui0qSDzIzeKrVAOkY3DZj4bcjPOmNeIOW8X5GPxEj+DU2LoCzmciKeRSSw0dy
	1PGXeqywj0GpQTdO9cB00U7GaheeMEst6YHdzolCmaq3sl8wrxx1UkKvxoZEsEtNcrDIbeR8YFP
	lAXpZhsLLN4+YRnbHUCE+9kGw+XPGdHupfT5vZjQA1TDc24OHASz8v3+yQ8VUODEpsMJJvYnE3x
	Ofo2vxx8Tt14gLnLrO/EfQOukMzcBro45U/jeDOB695lk1JdTskHa+H99IWh0eF0FeV96S5MKkY
	uUS+A66FeR+bD/+Y8pTjrJOUS4rqoifFlStVTWHiw2Lw26I42D7JciFi7NsuJO/z7NqW6oBIBkY
	hjzN6ieMI8GWb/y+/Q/w==
X-Received: by 2002:a17:90b:2681:b0:3b5:29e:11b0 with SMTP id 98e67ed59e1d1-3b945ee47fcmr2806944a91.17.1797441450511;
        Wed, 16 Dec 2026 09:17:30 -0800 (PST)
X-Received: by 2002:a17:90b:2681:b0:3b5:29e:11b0 with SMTP id 98e67ed59e1d1-3b945ee47fcmr2806901a91.17.1797441450001;
        Wed, 16 Dec 2026 09:17:30 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351ee680sm11806311a91.9.2026.12.16.09.17.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:17:29 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 22:46:14 +0530
Subject: [PATCH v4 6/7] soc: qcom: ice: Distinguish legacy and standalone
 ICE instances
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
Message-Id: <20261216-qcom_ice_pm_enable-v4-6-2c5ffbbcb1a0@oss.qualcomm.com>
References: <20261216-qcom_ice_pm_enable-v4-0-2c5ffbbcb1a0@oss.qualcomm.com>
In-Reply-To: <20261216-qcom_ice_pm_enable-v4-0-2c5ffbbcb1a0@oss.qualcomm.com>
To: Abel Vesa <abelvesa@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Harshal Dev <harshal.dev@oss.qualcomm.com>,
        Eric Biggers <ebiggers@google.com>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
        Adrian Hunter <adrian.hunter@intel.com>,
        Satya Tangirala <satyat@google.com>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
        Avri Altman <avri.altman@sandisk.com>,
        Anjana Hari <anjana.hari@oss.qualcomm.com>,
        Shazad Hussain <shazad.hussain@oss.qualcomm.com>,
        Ram Kumar Dwivedi <ram.dwivedi@oss.qualcomm.com>
Cc: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-mmc@vger.kernel.org, linux-scsi@vger.kernel.org
X-Mailer: b4 0.15.2
X-Proofpoint-GUID: P84BhiHkEk2iECw8ZmJuoeY2UiHFrHpM
X-Proofpoint-ORIG-GUID: P84BhiHkEk2iECw8ZmJuoeY2UiHFrHpM
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2OCBTYWx0ZWRfX5cqq94StmBz2
 zKernTS8a1cwOYDTEF4Xtr2DoAYRZa5IDtLi+jJoP+kF2QnuaRuCuWzLOWMaiTS8pVWFn0RTdXt
 jOvumy+1MxfMx7Zma/ozWttLtnrTO9o=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2OCBTYWx0ZWRfX7mP21hfWJtp3
 /pnPCdLiKcJ0PUDmh0i/eWWt0biyQc9FP9w2LkbTMhAGKLSDzKkzxx7qpDCBQHqaEJA/5rXJrM9
 4uqUJAe98zFORfchE30coqP5ITfQwVRySJal61j/mUVzueCEzmgjw4mCBS8ZaVxy+aQyzLNy7vB
 zu4FA38HHIwMF11zvJuuJA2wJCQWWD52Z7CL5rIGj2l4zcglZXxNmASQQOEvX4YhkLEHh1n+z+i
 WXNpsYHKmHITx6EKEIQt+ztlKqmubn9GhziiJTJJ6pR/vWvL3kwjCALMnwhlpVEHmRU2dyrsqf1
 rgUHfehM+tR+uI9rxd5BMcEdD84oCTxY5q79nz6YytetoTFGExq1WKbCkFfrf9pIwDR1DcBtNQJ
 3v4j25Z2sEGJJofloxYWTSw9QYHstt4S8fXF0vhmgR3MLMuaxE0DcO/i28AO0I/Af0EUUVqdQ8E
 7sIKap6RDtLYOZZm5oA==
X-Authority-Analysis: v=2.4 cv=M/bYuCws c=1 sm=1 tr=0 ts=6b22c7ab cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=dvM3yqK1JUlnHtMH7MIA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 adultscore=0 malwarescore=0 spamscore=0
 suspectscore=0 impostorscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160068

Legacy ICE create an ICE instance using the storage device, while
standalone ICE implementation use a separately probed ICE device. Record
which path created each instance so that their PM ownership can be
handled separately.

This prepares the driver to distinguish PM ownership in the following
runtime PM change.

Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
---
 drivers/soc/qcom/ice.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/soc/qcom/ice.c b/drivers/soc/qcom/ice.c
index d2e1dd88219c..b1c5bd4fb797 100644
--- a/drivers/soc/qcom/ice.c
+++ b/drivers/soc/qcom/ice.c
@@ -110,6 +110,7 @@ struct qcom_ice {
 
 	struct clk *core_clk;
 	struct clk *iface_clk;
+	bool legacy;
 	bool use_hwkm;
 	bool hwkm_init_complete;
 	u8 hwkm_version;
@@ -576,7 +577,8 @@ int qcom_ice_import_key(struct qcom_ice *ice,
 EXPORT_SYMBOL_GPL(qcom_ice_import_key);
 
 static struct qcom_ice *qcom_ice_create(struct device *dev,
-					void __iomem *base)
+					void __iomem *base,
+					bool legacy)
 {
 	struct qcom_ice *engine;
 
@@ -594,6 +596,7 @@ static struct qcom_ice *qcom_ice_create(struct device *dev,
 
 	engine->dev = dev;
 	engine->base = base;
+	engine->legacy = legacy;
 
 	/*
 	 * Legacy DT binding uses different clk names for each consumer,
@@ -660,7 +663,7 @@ static struct qcom_ice *of_qcom_ice_get(struct device *dev)
 			return ERR_CAST(base);
 
 		/* create ICE instance using consumer dev */
-		return qcom_ice_create(&pdev->dev, base);
+		return qcom_ice_create(&pdev->dev, base, true);
 	}
 
 	guard(mutex)(&ice_mutex);
@@ -764,7 +767,7 @@ static int qcom_ice_probe(struct platform_device *pdev)
 		return PTR_ERR(base);
 	}
 
-	engine = qcom_ice_create(&pdev->dev, base);
+	engine = qcom_ice_create(&pdev->dev, base, false);
 	if (IS_ERR(engine)) {
 		/* Store the error pointer for devm_of_qcom_ice_get() */
 		xa_store(&ice_handles, phandle, engine, GFP_KERNEL);

-- 
2.34.1

