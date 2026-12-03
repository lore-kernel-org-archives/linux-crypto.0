Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300585;
	b=h9wzOLS9qSMBCZoqH0jVk07A51d91lKowJqsfUF0IVhT05TRQTHtZ4ujZG3WY3Ok2m8Q
	 ZESdM1UB4xqbu07hys1PMvZKpZzhKRlKZIY3DCisYRmvCy/8fbP7yPcMhyxgBtK0l5h06
	 wAdw1MXvhASek5/tYNX59KkXev4KEORReQMahyNdDaZuZ+zb1WYacN4Nn20+YWVifX0sJ
	 rHqSpDRWFaI1hJLg8YVpQ8V9i8je0qCnc67qCBe+nVuADGz/AQgRfyyVZMZWJ+402L4Pz
	 CcL3t70GKZflqEcbOKIrmiIGY8utxIADhyNPRWGw0Sszwoz5aGzQaIOgyo/Bh6JsM3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300585;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=clzBb0y6+O2uuMXyXE9G9wWxYrDnT1Y41tB/iYQhipo=;
	b=L+FSpqKUQHlyVyLxO5/RZG+kixJjuIgNGZ5bP8MuroQirfFIuLkr30MSiv82PYlQdf34
	 FueIinQuCUxGsa73nEskDN67pa/Xc1n6qC9rtDRtO/SH3Yko2TnHBdiC3lG+c6OnieQUj
	 1ofofrGmRFLFWsHhggFZIeleLYOz1Yw807f8XzRj2xq0NsoXZbRHYb4I5ro9Igdy+0na4
	 OpBuZSAbqpCIIX1f2B6o26AlcMcVRXR3VvWMa0926E71wSjUGQCOHI9r+rRPfvZictIkA
	 MdvZMC5Js3ppP6juCy4/j2YvtGMEj85aw9rAUZKbQeP2A6Fkt+M8seyRt6X6ZoYuY9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Utd9j4wb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WbwMr3ss;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ED85606A337
	for <linux-crypto@vger.kernel.org>; Thu,  3 Dec 2026 12:23:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0ED85606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Utd9j4wb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WbwMr3ss
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGUSW192055
	for <linux-crypto@vger.kernel.org>; Thu, 3 Dec 2026 12:23:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	clzBb0y6+O2uuMXyXE9G9wWxYrDnT1Y41tB/iYQhipo=; b=Utd9j4wb1fgX3iZu
	LlfXbRbveH3aPx8C2ED1xb360TykZ9aHXngUOhM2efs+Ah6c3voyApTz5V22CodI
	eqputHW2LwxMRROFnz0bPAq4haXnLwbQPDlS6FAEoyISKdSHP5Lbz9ZxgXSJpo9s
	K6agTZvoVElQuzcDYceDBEpLV6ziOQBa1L/m4BC5dnMP+rRFkQPGjhCvjhJAdM1E
	dEn/P0QeitesjuO5+z0b/tQNT3DvcSkn3jRny7HF1PyohR/GHIwJwqY65Kj4ZQVx
	uQ8vxxu60T3AagSK3nX8Eiyz9UF1z2tu2M0VG1F/v+YbIGefOgiiNyRcUq5+xu45
	xLcmag==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb6cnrjes-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Thu, 03 Dec 2026 12:23:04 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b539019e1aso6148039a91.0
        for <linux-crypto@vger.kernel.org>; Thu, 03 Dec 2026 04:23:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796300583; x=1796905383; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=clzBb0y6+O2uuMXyXE9G9wWxYrDnT1Y41tB/iYQhipo=;
        b=WbwMr3sss9+fGuT/f1SemSQYIDfeCEzIlSlIkgzsgkGE7K6xQwwUJQkGvnwY7jgY4q
         L0+2LchpdMkNyrd2dQlHfw6CmTdR/S54cudR84TN3ylLBpAC36OftvaVM5GUpGDZRUKD
         ipmnhZdwa1Ln3TtwnrquWX5EsUtxRlWkmFzYJKDM16p8kCuzKgM55VWVpLobfJkzOmEF
         lCdLla6h2n/xHZL+2sgIBsodlZZF4QFj/ER8ldE5XIqiHSffbCFIljcFwxbunsp2ZKas
         4AJCDV+ts1EDXj8uDag96uTG1jWJM1+HJX44KAHB/aAIpvk48P4gc9c9XaK2O+8Hi3lW
         gk6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796300583; x=1796905383;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=clzBb0y6+O2uuMXyXE9G9wWxYrDnT1Y41tB/iYQhipo=;
        b=GdNk3vOetV+6YM1gwvtL8lNLco5MCNjgq0tpo8rK8QaYex1y0VEFUbQwKGxLZeG14U
         dAeyaYlO2hccjO+jzpzwcrFgPLquVpdwWXZRXS3yTxkM7VEt7lF/mR2VPIwkR52gFarh
         DsDfKvWeWmuNMPv0e+Fq603MRUXLlKDYOzcsUnvbHsk9+PBuU8q1Sr4qCizB+dprAKwx
         9lFui5rR0Su3XJdU/B/u8EY5AwVOnI2+XL2O5FhayJCJbCyvjwTx5JJt6EA/W1TJUMYn
         qtZHqKDfyQiQ69tTGJVj1K2vdFTVwHe0bnuG53algp+eLehNkpHJKvVwSHEUEKvZODAt
         joDg==
X-Forwarded-Encrypted: i=1; AL+hErEoHpPpwjzXjFDN/jWayZm0LeZXkI4s9JwUSKzq3U0EW895iuxZYdN8rR2iFoPY3Rhy0nrDkkEFpVb9m/U=@vger.kernel.org
X-Gm-Message-State: APuU4Z/p7Xa2IQAfm2bEKej6r1UvJtSaCR5h7DvM5tfTABLmndyGh+sP
	VWdOBc8xxijxh5g8NxvGTacYWSUgcMxl/zslEF5eUPfvmfVuAfXdM3pNaS4wxScQLNOR3li6Zkk
	6tQ2lKvWKxDe40T1Q+g9Dj97aCXCRIqvnC1k714cUNychUYk0q16SVrTFVMIIQLRQGCE=
X-Gm-Gg: AZFdTZc9ljr+wm00oNyi9HZ3hn46/Zra1XZY5VosJsezUyQtEoa7EYAXprpLEtCkKM3
	QMW0Rm4rl0gIqMXfz+RcFqmUaVqZlzS9rpDjJdf+5qBEhWHIa6KNu6SPQcM8O+zKlLS+iG3JhmE
	T6xLW3AcsISeVdnXE2Fzwim4Du4bdgayasB8nW4M3TaZWNYIYYyTOS7YK/dCEHd0CNc95sDxR1C
	dQp4XDAx0+0Q7cJmfzNYAY0dSuOnw45A9SIN+PGeYQNDtmjQUA08AH6W512l8S6PAzmbZYf44o2
	ysUuYMgm6TA7wY/Sa5k+YkTPaduqKnXAz2GhpyskuMjm4tzVNvkVKCNZIEFzTsEVho55IevvlJG
	cfIf8Axoi57IS+PioHfgMNV+HnFhOWPm60lXKrRunULI0RDlzOQpzQRhU/mj6sA6x8lOSHvBgzs
	Rl8e+mkw==
X-Received: by 2002:a17:90b:554e:b0:3ad:6090:a189 with SMTP id 98e67ed59e1d1-3b41c95be86mr44880215a91.45.1796300583047;
        Thu, 03 Dec 2026 04:23:03 -0800 (PST)
X-Received: by 2002:a17:90b:554e:b0:3ad:6090:a189 with SMTP id 98e67ed59e1d1-3b41c95be86mr44880192a91.45.1796300582623;
        Thu, 03 Dec 2026 04:23:02 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c764a033sm4320952a91.1.2026.12.03.04.22.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:23:02 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 17:52:24 +0530
Subject: [PATCH v3 3/6] soc: qcom: ice: Fix error path on resume failures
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
Message-Id: <20261203-qcom_ice_pm_enable-v3-3-86f79ce468b5@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: mrR6DDIQsQcKOfe0b_atFfV1deW0HBUJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0OSBTYWx0ZWRfX6g4K9nnek+XX
 wyTPA0csHoiOM5JMjXt3Kd84NHccbgjFuiVATAtmlFfjXdeerPJw8gcdtQrDuAk3DS5iErwlrKs
 nkJsFe/E6grpZeukLA9drytnbaEwOrg=
X-Authority-Analysis: v=2.4 cv=drBOmFg4 c=1 sm=1 tr=0 ts=6b115f28 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=XPUVvQuQpbHyghfjq9QA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0OSBTYWx0ZWRfX5VeT68v1jLq3
 ypX541k9MDLsvHwE73lpe8C3lqCLLjwdCgpOnHdwhAWv8mzEaX/taljLtyDBY++ZFtGVT2kSfJ1
 loccA5yWIu1/+uHFtTM8roqJehGv4FLKoxpVZ25NgcUl8I5NFv8C7MKh2qs/eM1b/k0VfWe2eWZ
 4mUQyH2RZY3HSHEFooBgag/aHFXHRFllhf+R2OsvR0qdsqTWwOFoVncjkHpfxFSF2tlv+aigJjZ
 73dQHOHp9VOrxx2zOcMDsikchnAT5SzatVIu/S+h5I4YAClCSnEWHM2le7pWalWjaojKpmOG/wI
 Dk6ISxH7AonIrVGrcPhuLw7HDKGMpWbMLLYYkOMmCbzoBky3oyS2OLmmcE04laGdR3nmo/csYCB
 k79xz7KydN92lbSt0XtJYPGS+ZHOCUMnVuCbOi9Y+Dx7DpPCyk3pm9+jwNd37LP2jLSn93tDMYk
 OBzycCWrfj3L8AwJnag==
X-Proofpoint-GUID: mrR6DDIQsQcKOfe0b_atFfV1deW0HBUJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 malwarescore=0 bulkscore=0 spamscore=0
 suspectscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030049

The ICE clocks are enabled before initializing HWKM and waiting for the
BIST status during ICE resume. If waiting for the BIST status fails, the
error is propagated directly while leaving the clocks on and
hwkm_init_complete flag enabled.

As a fix, disable ICE clocks and clear hwkm_init_complete before
returning error to the consumer.

Fixes: 2afbf43a4aec ("soc: qcom: Make the Qualcomm UFS/SDCC ICE a dedicated driver")
Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
---
 drivers/soc/qcom/ice.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/soc/qcom/ice.c b/drivers/soc/qcom/ice.c
index 50211e428a0b..beeaa6708206 100644
--- a/drivers/soc/qcom/ice.c
+++ b/drivers/soc/qcom/ice.c
@@ -334,7 +334,15 @@ int qcom_ice_resume(struct qcom_ice *ice)
 		return err;
 	}
 	qcom_ice_hwkm_init(ice);
-	return qcom_ice_wait_bist_status(ice);
+
+	err = qcom_ice_wait_bist_status(ice);
+	if (err) {
+		ice->hwkm_init_complete = false;
+		qcom_ice_disable_clocks(ice);
+		return err;
+	}
+
+	return 0;
 }
 EXPORT_SYMBOL_GPL(qcom_ice_resume);
 

-- 
2.34.1

