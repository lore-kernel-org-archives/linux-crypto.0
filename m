Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441414;
	b=TWpFEIKmDArJgrwvg8aLulwl288wYvMAdIzfkbbHqXRyIj5cnsXXo/aQwpmDiUEEOtMf
	 n6sfX2FhPLafJBA1YN9h+ZDSixiCjmy5EwNZIKjNIzfsrmymZqtPlP79FWFmUXPtmv/5W
	 wvWMNPKBhNHpP3QyiviA06uARkT2yJzLCnfeyqm5bjk/K+YKAuXcuaDzKy3Fiz0F1YMty
	 K0AqYa3b5AigUzMlbTGu4cVp0MtFgiUwWzotgmru1ZaugLBXmC1YSj0iY8eZTHoS+C2BX
	 E6jKVSWFS/rVc1Ben1+Bj8wNYiBUH0Yy7KlCp6RRHXcqjrnDAla2AHAx1eDFqfx+75A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441414;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=aVqbXmvoy//zBMWo4McETxlceHd8QVKDSorzAFttWcc=;
	b=4R1q3mC/IE2B0fJjgIVAeCNMQF1fo5XHeihcErXloJtP+JE3t6281PVYLQC4XzZP1MvG
	 FjpMr+/e404tQzXVoiUm6NkL/mkQd3vf4eZ9mYVLXETyEWxteqnb9ibZHQIyakyJ6pDke
	 Mui4BkUdKk6B/UCPgccsiR4qUGqBc+aoUQ2CoO5qPAecPnsu8S88DbWENhP569+sRZ2Bg
	 950IY4ix+ycFWmRbWHT+Uzq3u/aWHG4kIufnBLoHiRXWPPck+lEibn9P13oYq1+zjWF1t
	 gphxZB3TJbwI5kG51WhVqRM7crJ/qeZ+83Eoxz4FO+bN0RasFDDgUspiIrk7nZTzztA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="o/PBRkAz";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="cSf7Ti/G";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95ADD606A326
	for <linux-crypto@vger.kernel.org>; Wed, 16 Dec 2026 17:16:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95ADD606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o/PBRkAz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cSf7Ti/G
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGH51k7450641
	for <linux-crypto@vger.kernel.org>; Wed, 16 Dec 2026 17:16:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aVqbXmvoy//zBMWo4McETxlceHd8QVKDSorzAFttWcc=; b=o/PBRkAzmKD072cG
	XY8C9k9tl2npKtWAv5rLrLULM31og4qR8NQi9BZ5ECzy2E0KBNVklQ+llLG2CuDI
	JGd+7nCo15kDIftpkCejZxfbcOXUxSFpU55o2YgFY1Gh3pIUZ+R5Qs/dppFFCKwb
	C3FxBndhYHpuAmf9BLcE+178RGineG6/Y0oe/Q5ZVCpJmmKmk1SPTUwlOoN8k+MJ
	kONlTh8m0caRgvpCP4b2plk1T5KC9Jw3OXSYBlJ+4EM4aXo/Wqejc4kKxrXE58+6
	1Hy7TsKiGfvpGeKEZx5arFQHIZhilIQifM5NUhz7L58UknTr76JnD1moWgmNxVkm
	6nNdRg==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxg2aa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Wed, 16 Dec 2026 17:16:52 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8eeeab248d0so1400812b3a.1
        for <linux-crypto@vger.kernel.org>; Wed, 16 Dec 2026 09:16:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797441412; x=1798046212; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aVqbXmvoy//zBMWo4McETxlceHd8QVKDSorzAFttWcc=;
        b=cSf7Ti/GaV9cPK6aztmeWXPrOkmHYMxrBSxoXEeexqy8t9+R5WwJeDgcHT82/9+MCH
         JlOORjxgq9sdKelo68Bk5le0K/pC+ZwrSWRqFEFtClJtOBZxmTg/lr2BztQCd+F6lNMk
         MdvjiTTLdN/DyKlCXxagpXsef8Vv7ky43wjUz91OIteNvBSKqfhzguBY1vGeqewYipjS
         bWrw9SZB73cSRH/7uw/hg2nxB68eUaWxlOjagzdFlhRVdDpkhLXYZS8s0kmoyw2YR71e
         7Kkzb7aI0C+c0fmJAu25BMH5ayxXFOsZ8B187GsIFFe1W9DRRo0tq0uXkoyANmrmbR4K
         iPgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441412; x=1798046212;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aVqbXmvoy//zBMWo4McETxlceHd8QVKDSorzAFttWcc=;
        b=qZ9IeE8JBIqqD8lukJEgwa1/TwZjb3dJkjjhqNa3Jj3RuzeGQAPWusz3v4FO2USqcn
         W0Y7uq8ny99m0yoNGiIIJ6fZte5dyrVJ9KWWYp3d42IERQsajmygSOsV7++UrS3cgSnm
         fohmqTj9IqJQSIy4lFkZYwE95v9F/96wVTSi1WPbsgpr0d9c05uNvrZWktuiXl+Bw4P+
         MO+O9m7SbhUtat6sYvTdjIGy2EBGwQkaccvZkv1AH7KNyuqOMQqCA3ERbI7HJKNw235G
         Xrohfkfk6i1ObooFKF7coYOgz/swOaF2WbOTXO21ZQQ76z6pFI/i37OCxBaD0MlgCHkw
         cCUw==
X-Forwarded-Encrypted: i=1; AL+hErFGHJWnWsKokYr2KPuf7aDYOMVGVf2Sg5rLQ1cGQFqqMw+oXWA7clnXSoPvmwnt0wL7i1ZLtkxUE/PuQjA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGTDzEh4/eL3k3ezKyqb5WpY8dEAu54GeeM2XLAUwSlAL+zgk86
	kmlMYu8ds0pWHS0OEFCHcIoRr77+S8cm2Z882fuxERAIsjDo4An0qR0cR7vqrrgQIxPmlD7b6zN
	s989/gVJ734rTjJn4qOt+sKAXdvrWRn3qvr1n/RZHx7vaUoAwlbhdu+pvhAPzeHyWw6M=
X-Gm-Gg: AZFdTZcNXoCPUSi5uZHQjyJn7HKIjqH/ov6Pmt7AROW9zmjZ0SBFf5Lla0/ISJQWzRz
	s9lNOZFDrg2AT3V6gJlOeUH6RcJoxhBKBOu4aPna6Pi7kcLXCrRxtSBTxioz62gXUsaQr1pW3AQ
	fuYrDRBLa+A4/C/g7CNZREu3Ud9AALOvHOxaS7+QB8Y6uXPLg0BNVOE1qqei/SYyZvCuPg0B0GH
	JeZfUnpKicFjBy/ZkHTTh1lLya4lorwRiLNm2PY9gxS7kUGEmc7u8DrmrCroaxeX2oLyY984S/u
	JyUQqmafSatJ3umBem7xSlY53y9MwRNmGaqJ82Qz7wE+jBNMxD2U1ZSH8gjBUZbVIrTL//hcF3P
	bkIQ7dmq9lh5ZsixhKWPN9AaoHhaN4ys2cntQhuLZDiIC/DeQwXG3n20hKGqc7SXWr6ysebJQvd
	Wl7NdMD5mUNFzJqvj8cw==
X-Received: by 2002:a17:90b:39cf:b0:3b8:6d65:d43b with SMTP id 98e67ed59e1d1-3b94604b302mr2688930a91.50.1797441412146;
        Wed, 16 Dec 2026 09:16:52 -0800 (PST)
X-Received: by 2002:a17:90b:39cf:b0:3b8:6d65:d43b with SMTP id 98e67ed59e1d1-3b94604b302mr2688895a91.50.1797441411627;
        Wed, 16 Dec 2026 09:16:51 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351ee680sm11806311a91.9.2026.12.16.09.16.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:16:51 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 22:46:10 +0530
Subject: [PATCH v4 2/7] soc: qcom: ice: Wait for HWKM BIST to complete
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
Message-Id: <20261216-qcom_ice_pm_enable-v4-2-2c5ffbbcb1a0@oss.qualcomm.com>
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
        linux-mmc@vger.kernel.org, linux-scsi@vger.kernel.org,
        stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Proofpoint-GUID: wQ1V9jmY_tzAD7d8tWOb7470WCHUPxtD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2NyBTYWx0ZWRfX5+wv+6tE1Wb/
 eltvSf536+hgJAqTC0PSzKEgWunKg2gSyEbg4BaqH2SV3DvB+KWRQ+BI9wfyUGI0J27CPyIa0Yu
 p0Z9qxorRYHVTaaCB1mC3CQUuXO8cyE=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b22c784 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=JtEK2LMLIELB5vQj_oIA:9
 a=+jEqtf1s3R9VXZ0wqowq2kgwd+I=:19 a=QEXdDO2ut3YA:10 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2NyBTYWx0ZWRfX9nANLcx1HCr3
 8yzc+6eJwxKcq4rD5Y6TY3XB95w8bZ9OMgtdEywO75XTP4KjNj1pIUc5d48tQoImDuDmzubhKYr
 7JcJeBGWCmX0bzwyfeHMTQRdm7PcQMLzsZNL0j2oLIMIXY1shCkhFWlyrYr6bpHIHaLL1XBz1dm
 L8zIGyLrsWO8/eTM654ngfBldJRcphce1Av68Q0cDaKxz63itYqMJwhQAUNpWNinkdRE110LWU+
 8ixsjPWMsbq4eJsMhLlUzSACFpyA3/mJc6MW/gahgGD5mZx6xsjvCBX/vFY+vtGTHX+6lupx9sL
 Ru4lqJvartZjVTL8CmueSzCGwgAT7atD6onG2ilxsMEwwXPd9ZsKJEmySqpRM8XnXi/1bWsgZlC
 c4JICCvVwd2lEBvVTZ6YqG7X+NhhnRZafsICGmiEq1y/QZqcmuDgfk63BI0MZHMcEL5fvmBGiGv
 qVeyPQGnyxtCOPS79+w==
X-Proofpoint-ORIG-GUID: wQ1V9jmY_tzAD7d8tWOb7470WCHUPxtD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160067

qcom_ice_wait_bist_status() waits for the ICE BIST to complete, but
checks the HWKM BIST status only once. The HWKM BIST may still be in
progress at that point, causing a spurious "HWKM self-test error"
message.

Use readl_poll_timeout() to wait for the expected HWKM completion status
before reporting a self-test error.

Fixes: 7cc6e0c34b21 ("scsi: soc: qcom: ice: Add HWKM support to the ICE driver")
Cc: stable@vger.kernel.org
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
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

