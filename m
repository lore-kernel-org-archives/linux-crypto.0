Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441448;
	b=4AIl0BrG58gY1EFPmBpRnoYW7NerLd/g24ZkkFWqmRReiJSqerq4A9kCNoa6ejtGMhQi
	 P/PG/F6u8bT4l8NL8gT3/M3uafiFnX6h2Pc+Fr12luXakSeNwYlmK/iMCiZtuGmC1UduE
	 f5/rlin9V9E+E0HBSaxp6jJKQ3O2mBlax+q6vMVAtN5q/uz2/m2X6xOf7RunRZILoRFVY
	 47t8WIk/B+8FruJVRZpoXntpwXUAKWDkM5hTnTNIle+gC2m1Klu9AIy+PtjDrOXTSC/pp
	 9ptVNgkrYCuIw16Je61oqd+lMVhkmMh8U7KZRSDd964eQUOv3XlAIIFVqbInb0Ffgeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441448;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4VA6pCpvghVrVEXQmJwjnOeHzRS2zKl0W+5I1GXYAK4=;
	b=I+sQxilRZgu6bkvbAVZ6xAcAVSxC5UqB7Ac2OY1CFDBN2Alofxk8NwjkHNS6uq9tZGV5
	 Hr2pTixkuRYWUKGrntujcKf0dtR992Ipl42URnL+bjrb6EQgIP7kINYmfh8e+2wWtPYvi
	 w6FjRn+58Oh6u4UBhc8HbZIUEE6R66AKCkICgoxLCzDb23OH+SCVUKq8ucXpgdnKN8uXg
	 Q4cTu4HO5dF1O00JTlWULw5aXXnlgCPSP/74XpBKJil8Tn+tnhPCo0O/qZ534P2MBCfAM
	 AKouG7Tfu5UGLkfJ2k3WGRHHvzgucXLcaRqeWcEZwhdqyTcXJxIqX66IaEwvPOxJ5aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SJtdgQGz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dfJF8e4t;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB57E606A321
	for <linux-crypto@vger.kernel.org>; Wed, 16 Dec 2026 17:17:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB57E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SJtdgQGz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dfJF8e4t
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGForjW2893603
	for <linux-crypto@vger.kernel.org>; Wed, 16 Dec 2026 17:17:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4VA6pCpvghVrVEXQmJwjnOeHzRS2zKl0W+5I1GXYAK4=; b=SJtdgQGz79Gg4uKD
	wgi0X3IgnvRG+N568IeXiZpieiDSc3+fGyUBH4txOAZ/L6cr68Ke9tE9dsFXAOfn
	CyC8Qo0aaSwugztYYxAzgNHuMoUoJb8JvdV0mPtvF3cQ+uqfVX3jZ8giIVvDUiWt
	JtXAIVk4Cr2pdFo3C6wWMEPCIvOlx8Mm6d4sMYvLPVoQHmNPLSb+gFWz1URFilmG
	fGzi8F38P8IJG6mk1GCByLcozD0Dy5Hg7R7iflWzDWsmUSqI8CFycVhBTAQkb/fL
	cjxlQQTmUQXF/1uSkrv9g++C/GKwG7fNiv7O93/CaMNr09DK8TOCtLoecVe2NIlC
	dARROg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9crsrx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Wed, 16 Dec 2026 17:17:27 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b9511fb4efso981343a91.0
        for <linux-crypto@vger.kernel.org>; Wed, 16 Dec 2026 09:17:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797441446; x=1798046246; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4VA6pCpvghVrVEXQmJwjnOeHzRS2zKl0W+5I1GXYAK4=;
        b=dfJF8e4twqZVNAUXjt+2GwRO+mr0mConV30CmecarN9pwFFqaux24oHRO0r8243vhE
         L1YlZIEPbmRY6tfX9tgpIAjDGf1U2UtwMl1niCKlrDjFdLmGd1wCwO5QkEZuX+nng9ks
         4uD2gjEstxQAqju5ro8XE756omgZa1z0H+WdTP88jUTCpqBysUXxTBMkuyYzSaV5buOC
         uu2UHXbdodAFDti9+lnAYzsIDoWdxuusNb0Giw7Zumi1P+L7TZPbWkDR/9VCw1Ya1hHF
         vSLeZvZSW1HkEgiZeURwswBhXcMCGnXf24VIJ05tpaiYUWs4zztmqun6Zww7RT3AC88V
         dvWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441446; x=1798046246;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4VA6pCpvghVrVEXQmJwjnOeHzRS2zKl0W+5I1GXYAK4=;
        b=XB7QE/Sa+CuWWxuzfolC+RHA8ncbBZ/EB/k0E8hB4fwXvbjNDAGcGA7Qz0VraPc/BR
         icW9LrPNlxvQEeNb4G1y+CNrgPm4sjJbuO1s8bN+YOeZFjX+/kXOZl0hqw++rLbZh8hU
         eLGbceN9IqkFFZ+acSIuqxsYFfFHJkys/M/4mZAQgt72dZ5dsU/cErjQq29IlgVTevq+
         CwZEjD2GxlDFCQ51GBPFgVkrO8PhI7BFXDhitK7epVMqzXOvKeRYQTnoSkNUHJ8HjpCw
         P5CwuL4ty6gHNBW5tmlDzfgDGYg3fBFo+41oGotOxqZAhBwnyhzOfNqnb6LyBwnATMwE
         80Fw==
X-Forwarded-Encrypted: i=1; AL+hErHPKwhg//uevY4vEjqt1K5ak/Jngt80uCp8c5Vagbrtrxuy6rcWLV27XhazukQdHICkMJO0rpZ2UpDPDYo=@vger.kernel.org
X-Gm-Message-State: AB4q+uF8WRnEJkwtC+v+5QVN6tciOf/kyiW6dsKY4KOS/su8eL/k19Sz
	HkzD6wDZUzD+w5DmcAoIMEB6x95JroqmCwBRit6tUm9apNu3hKd02Nu2fYuFITmNUpypD1Ev7AW
	xOBUc9eP6PwLh3zHmCqktyePcF2do0LhWJkDNlFtqsVLuXGoj5IkY4jswDH3FD99pbSg=
X-Gm-Gg: AZFdTZe/9Jh4K7qPEivx/JsxV5XQwbMdsXMO++I/nvxEkNEnLg8vl12MtyfIsHJzb5Z
	GOliVCscrYF50MJavRUCB4R3l1zNfeOBqw8r5CnBhYVnkOydaLW+R6AJv+Eon3OuyAJq1bTTboF
	2Fxtk6eFi0krvg5XV7F0DdSQwRp+EF+BrPreXDnUDxmwzj/C8sdAuvXFFSj3+286OlLH5gkfRGt
	S68Vem+8SwJhEPwcTSFdWdkvi4M7yopXE424Ibk3PcNH9seSUM+SfrvjYD8XUbfMXrsYjtNvqvc
	65HFNmT3N9ioXyHrBoWSR4TN3SderMsGTwhpbv6LEiBU0O9oFWdS4Mvv9+vdc7QAPl4qQQ5dhqg
	oUkuTNFWScPdfkmc4Hkp7ZpS1CU4ikhJbw8/kz7tlOblot9BVapKvF6+wit0GOTMNbuZiQ8kmwD
	Q3sbEIpWJ3GialPbo/oA==
X-Received: by 2002:a17:90b:4b81:b0:3b5:cef6:12b5 with SMTP id 98e67ed59e1d1-3b94ca9c7b4mr2725137a91.66.1797441446355;
        Wed, 16 Dec 2026 09:17:26 -0800 (PST)
X-Received: by 2002:a17:90b:4b81:b0:3b5:cef6:12b5 with SMTP id 98e67ed59e1d1-3b94ca9c7b4mr2724577a91.66.1797441432818;
        Wed, 16 Dec 2026 09:17:12 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351ee680sm11806311a91.9.2026.12.16.09.17.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:17:12 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 22:46:13 +0530
Subject: [PATCH v4 5/7] scsi: ufs: qcom: Unwind resources when ICE resume
 fails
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
Message-Id: <20261216-qcom_ice_pm_enable-v4-5-2c5ffbbcb1a0@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=G+aJgNk5 c=1 sm=1 tr=0 ts=6b22c7a7 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=W8bsb4p8sh9gl6uokuYA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2OCBTYWx0ZWRfX5QcdN2iblcK/
 3I5Kgknr62wRcUoohsALW47cJEs0VRljpgFHxGy9zmSNtTVrqqZvlZJfbK0NNjyGy9cfgJr//uK
 gL9kQbTYePNpfjUY5Pl3fVnonZGpXW8=
X-Proofpoint-ORIG-GUID: PQ3nOrX-ZVY49EvhEHm9B5wBqWXmGoDY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2OCBTYWx0ZWRfXwqw2tF8W1XTO
 Cmp0Vjser/X3Q/P30JqULGOZNSSN1o44xTsfdUKQzY+CywSYNkU67HcHiPJuk3spyZ98+SK7z06
 cDb8scjm0ZHf4910P3OhPEr1+MaZ/BECPkGVDafAIHVwT9k8MGdgOtfAqvk2d3dt/a4hZ3g1PWZ
 +uompluZ/dDdb9KH5VchKc2l2W78kFIBTpPUqoYKTmuxKGRcTAXdwg/zyUANK3N6TKQa5Kr+v94
 hSLHrMQ4E07ReTDKwK6ubJ8n8wlZ0n6tw5fOohUiJP0C2G8fpnuVisKjXEJ2tbnmdN1qEsQA8C4
 U7RYgTnfdRwx5NQV7KoX75vUGIKfI90LJhtFVecAGs2g3dCqoKt0EaMJDJpgd/Z22J2slPDVEXT
 pMI21gvESJt4F73lYKF+4whse5ajctZF2XpXxLsuOuP1+o3iDTqIYZoumqmi7/fvPvgrCSYGwRp
 TXhQmLHQuYnmSPeb0fA==
X-Proofpoint-GUID: PQ3nOrX-ZVY49EvhEHm9B5wBqWXmGoDY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 adultscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160068

ufs-qcom resume path enables lane clocks before resuming ICE, while the
firmware-managed path acquires a runtime PM reference. Both return an
ICE resume error without releasing the resource acquired beforehand.

Make necessary changes like disabling lane clocks and releasing runtime
PM reference on a firmware-managed failure.

Fixes: df4ec2fa7a4d ("scsi: ufs-qcom: Add Inline Crypto Engine support")
Fixes: ad44cf1b2845 ("scsi: ufs: ufs-qcom: Add support for firmware-managed resource abstraction")
Cc: stable@vger.kernel.org
Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
---
 drivers/ufs/host/ufs-qcom.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/ufs/host/ufs-qcom.c b/drivers/ufs/host/ufs-qcom.c
index 6afb8498b8c2..67de6c06f135 100644
--- a/drivers/ufs/host/ufs-qcom.c
+++ b/drivers/ufs/host/ufs-qcom.c
@@ -859,7 +859,11 @@ static int ufs_qcom_resume(struct ufs_hba *hba, enum ufs_pm_op pm_op)
 		ufshcd_readl(hba, UFS_MEM_ICE_CFG);
 	}
 
-	return ufs_qcom_ice_resume(host);
+	err = ufs_qcom_ice_resume(host);
+	if (err)
+		ufs_qcom_disable_lane_clks(host);
+
+	return err;
 }
 
 static int ufs_qcom_fw_managed_suspend(struct ufs_hba *hba, enum ufs_pm_op pm_op,
@@ -886,7 +890,11 @@ static int ufs_qcom_fw_managed_resume(struct ufs_hba *hba, enum ufs_pm_op pm_op)
 		return err;
 	}
 
-	return ufs_qcom_ice_resume(host);
+	err = ufs_qcom_ice_resume(host);
+	if (err)
+		pm_runtime_put_sync(hba->dev);
+
+	return err;
 }
 
 static void ufs_qcom_dev_ref_clk_ctrl(struct ufs_qcom_host *host, bool enable)

-- 
2.34.1

