Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300580;
	b=4nX8bDd35VYB7zhqAqngdHaeI/0SB5ZW9p3elD+vIUSEIwjb5xyYW/YjG37XgBTDOgQu
	 s7s8n5tXuq5Ebv9OElDvPuDQUrnJODaLNAVEbJGtmV+fU4l8G1EFeAX+BveAIferCTnbn
	 hayQW67TmJmKWCFnvIOm1mP+Eh9XMM856u2fnGOj1G8nGiWphBJifEbWklkstJ8z3yj3D
	 NSwRNsesQD0H3xaTiUqrBsH1aM4SU9xkx+01b9Kd40Jtc1bht7ERrXZO7E3Yzsc3QdsXC
	 WYOxyciuplXMb0GJsQmTRy6ce5R9wErIhfoKZELLjPMauajzZ6oyiR96RiAkJ7laXkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300580;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=byaBp7zhCq7aFaaQO+0pRr42QKT6tzKNOM1Q4ztF5Hs=;
	b=xarg6UaN1Vbd46PR2pYLX0igzhX1ioUtsc3qGmSGMMEUPn/YlqHc+ypbHcuFJzJoZZRE
	 0aFSW2ukZEzjQGzEpLpdO32UJITu95ici+d4VNkDxYIBdcLASXiyoKnm0VMbcIW8PfSAY
	 7Yw0sVLWrivu2t/W2iNpK0A2fP9SCZmLISXwlVsN2zDyBn4OZZMAQoFgwvKne5iNGfg9r
	 AwY2d6yyxMCPicjgsCh3vSwGAq6KKd1A4+s/vb8/CTbbo63I1umEWizJqZvY5BmWM4In2
	 3Z+wi16GUpuGm71v2qk7dZ9C4aqMS613ed76/lrEnJWQBditGGnpUo2C0iPJ6WHw2/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="FpX/+Er/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SbQEmrpx;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9C25606A32C
	for <linux-crypto@vger.kernel.org>; Thu,  3 Dec 2026 12:22:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9C25606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FpX/+Er/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SbQEmrpx
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGUSU192055
	for <linux-crypto@vger.kernel.org>; Thu, 3 Dec 2026 12:22:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	byaBp7zhCq7aFaaQO+0pRr42QKT6tzKNOM1Q4ztF5Hs=; b=FpX/+Er/wWIPi11A
	3KIYLfErUKZeuvIsULYkfaoL8Xuc3AlB2K7tq/68jbZEC4PMX/yB4ss6G7pPJGTk
	1178CtrPdEciPxVzPwAXApFnl0PfXQNqgoOt+/M2MBgCQXVYdkg9aVQYzM2hOWVC
	89uOjyMHH+gBwdNE3RXcMsUKLhCX7X6tluxtjIRIfRAfTGwqrLyCTKrKhMEj8QDW
	81XkBnVrV3dYEY0D1oMVEXIxvrXm93jZTB7x6PA9YTZoqYY6QZm7UWv585RKirbA
	D7tUh0P20J3QdYT2WF+Z2fPsAfFCyjR8n54jD29kjFPBhT4+SBe84gTv1ORp4xrf
	1SFAxw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb6cnrjeb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Thu, 03 Dec 2026 12:22:58 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b539019e1aso6147985a91.0
        for <linux-crypto@vger.kernel.org>; Thu, 03 Dec 2026 04:22:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796300577; x=1796905377; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=byaBp7zhCq7aFaaQO+0pRr42QKT6tzKNOM1Q4ztF5Hs=;
        b=SbQEmrpxfMfS9AjBhJlttwCBPq0R7d4sMx++ZP9mrEqa8VLG6mUKB0/KxX7hxY1sis
         t7Iig2D0gcKAvoCQ9U7zY+PVueaiW5aFyF+fvpJ7E1Md35tTZ68cItgke7fZOs0nIQim
         D3ykeh/4kj4kgOYDgk3yY/BXfsjWmlVpUlea/n4O6J941TdZL3D5yY4Pd/hhNIYJk2Ij
         CrRwcJVsRI7T8FvfJRXvoxB5hO+pUnrW/kbWl5inS4XUd4SS2hG+ZtIcoKsa4hV9BVdW
         8iYxfHgNT7Z1zBAvQW9cIbH3yIKpMoNj/+Sa9Ll8ATQzjt7IOEeLnSxRJMtCU/hwKd2B
         N8wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796300577; x=1796905377;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=byaBp7zhCq7aFaaQO+0pRr42QKT6tzKNOM1Q4ztF5Hs=;
        b=EIJpcR2xMU99+necs44hqyZOdfOLWQOPZDoPsWDFtJVKHnUTkFIaYqIHjIPRweYH1f
         bnvtzvm5EzkP6e5sslGEnZBzzAbLaw0PG9ut8rqvyiMzKwJEHPSWOhO2TTaFuSXe4IMz
         qM5o+6ePtRLymj+/dJxrTueM0BMyGIRru5cfq7YYY841sDytVqZY/d+hd+KBF/+9iSiJ
         wDIXfzoy4ollKgL7UVOku3t+UPNT1V1IZAKwcqXbyK/FXKvOJfuVioOeDsDUuBcO6O4l
         1e0jP5+CzIgumKMoHoZ8lcWQx0nW7ryQTbYqUval4P3PCtODMIr+sw9YqncBrM8dE4QW
         Y8+w==
X-Forwarded-Encrypted: i=1; AL+hErGSAxxVpAWq7yzbEZuPq8Cz1g6b3OHOxdychg6vBnPyf5Sm0xBLVBbq3Z+nvkHxqsCyKiVsTv9itk3yfi4=@vger.kernel.org
X-Gm-Message-State: APuU4Z828+mowLt9M+4ju0yxl/jHn4xcM2H8tyErNUFOn52p3pnVEz8r
	BCacdKcBmOLRZieFSdWo0RUXaoEIswIeCq5WwyZCu3GNf7PBl8DYiRIj5WyHbijxgh+nMwCYh37
	YHpo7+gu0c/puLShdnxizAxWu4OPmzOMuim6cC61rIKGJ+AbdW85CUgsj6LvR0wvq/W8=
X-Gm-Gg: AZFdTZcZzcgT95778+I2+L3sbIiUPT/egpitd102TXMWVz8tCbytc9LQp4BsoGwuDPb
	sIywmeBvxdl38JFfdNpc2Doxf9ctKNBA9tv14SV4I2/ITFNMhqwfeVwS5JVVZNGzfuL2C20AFvh
	Lbq2vy1DIPoa4QEyjdQzYGG85XTDv8zIJYypOo0iZzOjkdIja2J4sFF8rdGs0OJFQFqkciahoRn
	nnIfWCkkA6gfCObhR25CPKSsSZjOoA/iAG5Ac8kWWYeBooCpE1XX0gxDhbw49PXZFa3R1ARooBR
	PLi0ybgOxXCp3KfciqtiqYUijPUQ9DwqzdAVt1Hdi1TolU8ftv+MesbRjdZHduB4xjJA+5rHV8h
	hFBGEURwkjzqTYSrqgH19UBtJU0IRmBX3cKh3QBttp8Oka0646OcNMSalVF45V+XSKqVPfnWlYo
	56kobtmA==
X-Received: by 2002:a17:90b:3148:b0:3b3:cab4:5060 with SMTP id 98e67ed59e1d1-3b41c8ffa9fmr46082619a91.17.1796300577085;
        Thu, 03 Dec 2026 04:22:57 -0800 (PST)
X-Received: by 2002:a17:90b:3148:b0:3b3:cab4:5060 with SMTP id 98e67ed59e1d1-3b41c8ffa9fmr46082592a91.17.1796300576574;
        Thu, 03 Dec 2026 04:22:56 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c764a033sm4320952a91.1.2026.12.03.04.22.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:22:56 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 17:52:23 +0530
Subject: [PATCH v3 2/6] soc: qcom: ice: Wait for HWKM BIST to complete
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
Message-Id: <20261203-qcom_ice_pm_enable-v3-2-86f79ce468b5@oss.qualcomm.com>
References: <20261203-qcom_ice_pm_enable-v3-0-86f79ce468b5@oss.qualcomm.com>
In-Reply-To: <20261203-qcom_ice_pm_enable-v3-0-86f79ce468b5@oss.qualcomm.com>
To: Abel Vesa <abelvesa@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Harshal Dev <harshal.dev@oss.qualcomm.com>,
        Eric Biggers <ebiggers@google.com>, Ulf Hansson <ulfh@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Gaurav Kashyap <quic_gaurkash@quicinc.com>,
        Adrian Hunter <adrian.hunter@intel.com>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>
Cc: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-mmc@vger.kernel.org, linux-scsi@vger.kernel.org
X-Mailer: b4 0.15.2
X-Proofpoint-ORIG-GUID: yCUCPtTNYANSpylkVaozg7lzz1gB_K47
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0OSBTYWx0ZWRfX1xlW9fU7oWLH
 AVcqVYCcg281XZiOKnzEDMpQXo4oBhJ/XDzsLU/c3Ts5HHf39n0a9sf9dTMZFugtCZzKw8NjiEU
 5XtyVPFMtEn8B7xxDBA54Ysf6kXb/3Q=
X-Authority-Analysis: v=2.4 cv=drBOmFg4 c=1 sm=1 tr=0 ts=6b115f22 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=JtEK2LMLIELB5vQj_oIA:9 a=+jEqtf1s3R9VXZ0wqowq2kgwd+I=:19
 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0OSBTYWx0ZWRfX1Kf8alQIIDt4
 9gsgtMM5qZ/ejyb1m2xVOMQX35W+xNuwtWxV0ni7DKXQzVvoKwAaRD/zQwRZcgwDZcRceK11jb8
 SkR8xkf8A8saiKIVnHE8gWC5kjtKwrIfLYHq5G2NoSJgdIl+xpKWB0YfoLDagwhHa8H8w/F3M/R
 pAj0uO09I3u6cf1E0o1/zhDivxPHpZAm3/a0mT5amwm02uwprk8zt/kLu8BC6Ay4bRgXifi8jUn
 it3hqOSnjrPhn6Nc9jsf0MaHNn14s8AxsCe+keNiSdhZ9QYoQwM8NUsIuBf10MrksLtk6y1Utqn
 m+KUUHHP8KIAu1hbJsBqGMOj05YDEiiKzjSr6npyud/boJU3VhuJV7ex2qA4fuH+e04roFrZxcb
 om6+fBAZFUd5nF9eIRtVDD0IfayC4cDAlzdQDwZgfNJTnpGNx4oQz2OYapdFbZDZYvK+MiOmN/H
 8XbY/n1Uzeynp29jHHg==
X-Proofpoint-GUID: yCUCPtTNYANSpylkVaozg7lzz1gB_K47
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 malwarescore=0 bulkscore=0 spamscore=0
 suspectscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030049

qcom_ice_wait_bist_status() waits for the ICE BIST to complete, but
checks the HWKM BIST status only once. The HWKM BIST may still be in
progress at that point, causing a spurious "HWKM self-test error"
message.

Use readl_poll_timeout() to wait for the expected HWKM completion status
before reporting a self-test error.

Fixes: 7cc6e0c34b21 ("scsi: soc: qcom: ice: Add HWKM support to the ICE driver")
Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
---
 drivers/soc/qcom/ice.c | 22 ++++++++++++++--------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/drivers/soc/qcom/ice.c b/drivers/soc/qcom/ice.c
index 65114fd76f77..50211e428a0b 100644
--- a/drivers/soc/qcom/ice.c
+++ b/drivers/soc/qcom/ice.c
@@ -229,6 +229,7 @@ static void qcom_ice_optimization_enable(struct qcom_ice *ice)
  */
 static int qcom_ice_wait_bist_status(struct qcom_ice *ice)
 {
+	u32 hwkm_status;
 	u32 regval;
 	int err;
 
@@ -240,19 +241,24 @@ static int qcom_ice_wait_bist_status(struct qcom_ice *ice)
 		return err;
 	}
 
-	if (ice->use_hwkm &&
-	    qcom_ice_readl(ice, QCOM_ICE_REG_HWKM_TZ_KM_STATUS) !=
-	    (QCOM_ICE_HWKM_KT_CLEAR_DONE |
-	     QCOM_ICE_HWKM_BOOT_CMD_LIST0_DONE |
-	     QCOM_ICE_HWKM_BOOT_CMD_LIST1_DONE |
-	     QCOM_ICE_HWKM_CRYPTO_BIST_DONE(ice->hwkm_version) |
-	     QCOM_ICE_HWKM_BIST_DONE(ice->hwkm_version))) {
-		dev_err(ice->dev, "HWKM self-test error!\n");
+	if (!ice->use_hwkm)
+		return 0;
+
+	hwkm_status = QCOM_ICE_HWKM_KT_CLEAR_DONE |
+		      QCOM_ICE_HWKM_BOOT_CMD_LIST0_DONE |
+		      QCOM_ICE_HWKM_BOOT_CMD_LIST1_DONE |
+		      QCOM_ICE_HWKM_CRYPTO_BIST_DONE(ice->hwkm_version) |
+		      QCOM_ICE_HWKM_BIST_DONE(ice->hwkm_version);
+	err = readl_poll_timeout(ice->base + QCOM_ICE_REG_HWKM_TZ_KM_STATUS,
+				 regval, regval == hwkm_status, 50, 5000);
+	if (err) {
+		dev_err(ice->dev, "HWKM self-test error, status=0x%x\n", regval);
 		/*
 		 * Too late to revoke use_hwkm here, as it was already
 		 * propagated up the stack into the crypto capabilities.
 		 */
 	}
+
 	return 0;
 }
 

-- 
2.34.1

