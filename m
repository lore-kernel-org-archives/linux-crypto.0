Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809740;
	b=Ex/dv/YjaL7h8tbQzoxzdEJApz38wfouP/bwtNf+7Y/7FdQUnpRni84sywVphMO8fOWX
	 e7YYO924ks5iOTKtG9l5I38XgcHgCKTyFY8i4qq4i+3z09fKoRnB9K0FLR8mXvMN82Pmy
	 XUXJMLOdB8xCYhTv359bbZIVWJbMgecd/FtfjPpHOUB2B0A4d19rYN0tsuhK5ljg57Gpk
	 ftlaZNnr3JNysXXQ9/0KEnQosU+j9RVvSOKspDblqLAIKeCyVkqGOIVDBieTV7fzXYENS
	 djgmRxBILJbe7Mf3JLeQOM6EgFy1DBgh9jpEyqZTj664f/+CfYUHyVuvXtYYYHi8MEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809740;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UWnqrXiUPvQZ3XkzfSK92GVYAfBrsMcirTVU5SNj9P8=;
	b=JyeAiLec3mFgKy0WgufBPbR0bioPthM1jSUxS6bUZN181B/SjOS/kn0n2l0w3qraFm6t
	 4CJW0n9iLA0Yhh2cWMllT5yOTjqa4gwv3RJc4u1p7hF9h75sk2UKCU47U6Ai/P3bkarrF
	 WYUn6Dxj+RNwipNbM8lTvwONW3nj7j1UYA54pA/UlXv/pCWEbNB4V6PPJDwwLO760zHoN
	 CN9rpZDilWhN/UQKTuWzW/U2UQh1MPSRW95zsXHVTc/d6YLhrI3sSPoO3Wd+svgtD/x5O
	 qvp8Yz6u5GHaaeqTMeW7m3imSga3MeNKhf1WrHlp7MXqqj2YrIFvsmdVawlP9m/4Hfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MK0p2zZq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QFpw0xfB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F882606A335
	for <linux-crypto@vger.kernel.org>; Wed,  9 Dec 2026 09:48:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F882606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MK0p2zZq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QFpw0xfB
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97a6se3273200
	for <linux-crypto@vger.kernel.org>; Wed, 9 Dec 2026 09:48:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UWnqrXiUPvQZ3XkzfSK92GVYAfBrsMcirTVU5SNj9P8=; b=MK0p2zZqMh5kYnwM
	yEyAAdJQXrMNFOxNlPoWLvomivjMVXoO5dwoumG/TwzH97/EJyez9Im3T8I1Cw2z
	Nj1/YlE3VtjIomFz2VuKilJK8wDdTN5Euq/mWp79LcuqHZohVrn7E17YVZvoGu6/
	lpJ4dFswZgfdShIU0LnBohNbKeOtWDABErF63Jj3JGQDpsOLsQ+9nhq2QZEyVb9v
	l+sx7c4SPVvuzsAIQUPwf2G42xzAUqUMhAOyAuU28mHbPImfwW7gFT3wDLlETxfJ
	dulweTPeQIl2L/IHkM7bpl6oMNeSi4kYzsqiSCfldg6HA56cvdj+p3FxorGKXXJJ
	xFXF0Q==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9a9vgk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Wed, 09 Dec 2026 09:48:58 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-99082f450bfso464265241.2
        for <linux-crypto@vger.kernel.org>; Wed, 09 Dec 2026 01:48:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796809738; x=1797414538; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UWnqrXiUPvQZ3XkzfSK92GVYAfBrsMcirTVU5SNj9P8=;
        b=QFpw0xfBxHuS/XFJDbxtkVsHT3oaFnST+AA0Ygr8KFgvzwxy6sTAXMa9oix3vyPcil
         /+Nj7A33ikEasoO7DVpgG+b60bVFJeWT7b4jYo4MfI3c32hBdcfCj+XtUdeEIVQTQZmo
         3ceyXy6ZfumWpmN13bRpDfHgunmpzbJCQ3r7KWyfYaMyCuDYJH5MnHaw/76x3Aj4L5m6
         kgb7r8moq4nOHWKjnpYNAx0PUcHI7aGexhVRsBI9U51BLWqdwBVyxP/RX8gpL3B3C0+b
         NnLc201jyc5EilxoaZNHMzim093PZlmBXhGrNNCcvQCnTq00fm0NTp4Kl9yNKWy2CFh5
         K1wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796809738; x=1797414538;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UWnqrXiUPvQZ3XkzfSK92GVYAfBrsMcirTVU5SNj9P8=;
        b=hzWrwNivgaOCiWIIS36/cOU6jP9XJfj464cFc8yVmnSFZJJA3ShCmJwQA+r1FY3C8t
         qY3NWyBGUGr8zYohcKCYs+fczA358lqzxK36Y0fuqZmSRe/ebw2XK4o5qAyjO00UcQ5E
         B+y+eat+7gPb+Rb3qg5eJp55ft+TYtK0dNH4MKpqRzlfkIyTJ62nrqJ/IbdutguWAP47
         zB+co9nC0MUkFuQaZ3mMPhxcIzWwWu7xyYVV4fS7nX4x7MBZTuLME6n4NxEMcyEtsjXU
         vqx/J1ydqsKHGp3OvBSP4pbfqnB0eZOPV4z7dWdw39n/WPE61VJik68Zps0ADG6iEoyn
         MUBA==
X-Gm-Message-State: AB4q+uEWjPdz+zsoBrmG0Vvh31nz2THm640Szzd06Cf3kMAgbIb64N4z
	AEC2seV20Hf6PK6OvuK0JeFcHB+JyE4U2wmZtEqHscv0FMXUZkbvoKdYDRCKDW2mMb33K99P+oI
	RLUWKV578ViI0UjeB9gbXid5OGq+9ZwRq7yAbOLdMjJJO049C6cyDyTQRnIp56AEq+F4=
X-Gm-Gg: AZFdTZc7BUafPS8G8WNGfm5+z53PX19N7v1jLeUIHVUuObbxKdPkscDBLs7d1foFKHr
	sBh3DI446yGO+R+VgxcS1qcH7o3oR5g76tjTQCfPu/ye2sWVdmt6KrA8I7hJv734g1isMV8Jwfa
	NO9YqMU6CW0cIP/A3AKQf1Kmi0s9IU8QCwjKIq1FeMbT3IRmhS6QbK0fgr08m8TOAehYVlu0IPt
	UXT7Ty7BO9mrSGYd3V790orQmGvR2crBtlHvJ6f39wCDP2QkA1cEvuHeVmaaS0D1bdQGktO0h24
	1HC5g+6ffZX0rIC1CtSLJMMf9qRsj0HEs3z7TM+i9ySl4CpFO3m/G63EHc299NLlmd+s8nsPkqi
	ZtATLczP5KDDFN34gxs7ai+ISS7aYDO5HGdJH/HZihaarLnYDV0LiJnDL4ffjXY8avzamNwkQhp
	ykBjb00a2dU5Op/YUttsIR7E/PFcLNzDw++b27Op3zTsW3YJ4uCohRHF6Pk51CMyw=
X-Received: by 2002:a05:6102:a245:b0:7cc:cb56:bf83 with SMTP id ada2fe7eead31-7db48ea9c00mr609077137.12.1796809738201;
        Wed, 09 Dec 2026 01:48:58 -0800 (PST)
X-Received: by 2002:a05:6102:a245:b0:7cc:cb56:bf83 with SMTP id ada2fe7eead31-7db48ea9c00mr609059137.12.1796809737755;
        Wed, 09 Dec 2026 01:48:57 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a338d12sm4888695f8f.56.2026.12.09.01.48.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:48:56 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 10:48:43 +0100
Subject: [PATCH v17 1/2] crypto: qce - keep the device resumed until the
 request completes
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
Message-Id: <20261209-qce-fix-self-tests-v17-1-7845dd46b078@oss.qualcomm.com>
References: <20261209-qce-fix-self-tests-v17-0-7845dd46b078@oss.qualcomm.com>
In-Reply-To: <20261209-qce-fix-self-tests-v17-0-7845dd46b078@oss.qualcomm.com>
To: Thara Gopinath <thara.gopinath@gmail.com>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>,
        Stanimir Varbanov <svarbanov@mm-sol.com>,
        Eneas U de Queiroz <cotequeiroz@gmail.com>,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Eric Biggers <ebiggers@kernel.org>,
        Demi Marie Obenour <demiobenour@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Russell King <linux@armlinux.org.uk>, Abel Vesa <abelvesa@kernel.org>,
        Udit Tiwari <udit.tiwari@oss.qualcomm.com>
Cc: linux-crypto@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, brgl@kernel.org,
        linux-arm-kernel@lists.infradead.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        stable@vger.kernel.org, Pankaj Patil <pankaj.patil@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2329;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=30DV3TatmaJGzEBckzy+MzOTswpOTB/KBoBu5D3va4g=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGSQFqrv6/Gnf/h8X44wbIQVYABFRqQYYiY9+b
 3VmMm2jGKOJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxkkBQAKCRAFnS7L/zaE
 w8TWD/49A8bdCirAaTVnmmSPD3IqXtLueWwz/daOn3qVDvVZDP6k6HZg6IIUtMjgUwy4/oZluPb
 YM4EPizT6o3VDMb2OyRU5XM7mSlpz4XZwdRfWmV038yP+i+GdvFvSkU4sDIIfZAz41/4Wr0H3gs
 /BjU1IaQ31ZFnR98I9iLotnbgzBo5zp6j3ytVi67osgPeFTkz5sktvZ/JsBRLBqPLQx1t5sw6uP
 Qpy46fTALmFFtb+8lRXBZHfxnQNlSeD0AjlPSjaUJ1r8PrmCiTKPcXFeLJgSDGof3j6eSNSSfVS
 4qnRPQpIai0yd19gTGX9hr5rcVU1wdOCG1PJEjf4jVadtcgt8VIkmm6mguVCdYTdexsIN+CBulG
 29VMfEDCVTjKBhmtpD0qYjNRtjMT0J9S/EK8uuED6C1neOv/XxzSeQowOIgzCmEGP9xGOmKEySh
 CRDsvxyl3RB8+Deh9JKdg0QahG7OCsEEOxgnV2HQm06j9LjxdjR1IdJc8PEjOqfgt+ngL/sw2wN
 /nnTng3Xn/jOJGSwHtp//AGDvaYmBVHz//nYGs3P6VkaxIuGlFPgeskIPCgv0QddKxJ2Lwdo6mW
 60FPrrs7ba84o+iG6HfwC+cIfeOkuloQ/08RiU+dhfkAIpfwtv461fDOThqWQBrJAiHZ3u2UYJ/
 GdKf/wrGLrjtAVw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b19240a cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=TP9iFuVVejLwt_J5TtEA:9 a=QEXdDO2ut3YA:10
 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-ORIG-GUID: SuamjeuDCkWy6VFmUi4E-aDauQeDPBDH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNSBTYWx0ZWRfX49IwLtiUinrb
 bVDvnP+Y7FEJveuHyjLDySnB6Wli43EOWTwj6Odq+OKhC5nFRHz/OG4u0KOSHfVt9GlFXufkwQP
 qg4+boEydwL37+ujHjYLa9peiKrGxK4FxgLrSHzBDirPO5pho58CWz7mR2qJZKJllVhcmdQUXw8
 Jo/o70cIXE1LdpR6jnNKMVf6sx3bQlYVJH8w3f99I807UCDhaqGlt2Bk1vEn9oUTqwUFR4wiyUY
 cpt9sVagllWTDW+JKfCPw9b1eD7bh4Q+4xFE5eWKHrJ0C0g8rwHjlhbzbF78G4Fw6uOGyo2+Uka
 qJAQ61DJWU2U5xt+bXljl8gbjD0UjTFo2JH+n6NiwIyxz1E9hc8kC9ZxrZxTyaKqWyR4OTV9gkD
 oTAdqcVwwN+3pK1ARf9Ggy5D3jjospZ9aTI1EZBmum2D5n8tcSpiUUrL2imtDFRb3jkYRTuJBqk
 7bOjf/krw0fog64lfkQ==
X-Proofpoint-GUID: SuamjeuDCkWy6VFmUi4E-aDauQeDPBDH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNSBTYWx0ZWRfX2PGWo1MbjUAz
 4AOf3cEx+OfImBq39uASuhULj1PWtdd39XC24wFMBtsKQxHFWUuiRA+AwCGnq9Mfd6Wpn5ICRVn
 azmWEP7wLq73zqfjU2S9XpGdu5z+PgM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090035

qce_handle_queue() only holds a runtime PM reference until it returns but
the request completes later from the DMA callback. Autosuspend can then
turn off the clocks and drop the interconnect vote while the transfer is
still in flight.

Take the reference before dispatching the request and release it in
qce_async_request_done() or on dispatch failure.

Cc: stable@vger.kernel.org
Fixes: 6f5569203bb6 ("crypto: qce - Add runtime PM and interconnect bandwidth scaling support")
Tested-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Tested-by: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/crypto/qce/core.c | 21 +++++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/drivers/crypto/qce/core.c b/drivers/crypto/qce/core.c
index ddb4df3d227f801e566422491b488c5fcb777717..204e330f530946988b831201c2165b8420f73ee1 100644
--- a/drivers/crypto/qce/core.c
+++ b/drivers/crypto/qce/core.c
@@ -92,12 +92,7 @@ static int qce_handle_queue(struct qce_device *qce,
 			    struct crypto_async_request *req)
 {
 	struct crypto_async_request *async_req, *backlog;
-	int ret, err;
-
-	PM_RUNTIME_ACQUIRE_AUTOSUSPEND(qce->dev, pm);
-	ret = PM_RUNTIME_ACQUIRE_ERR(&pm);
-	if (ret)
-		return ret;
+	int ret = 0, err;
 
 	scoped_guard(mutex, &qce->lock) {
 		if (req)
@@ -121,8 +116,21 @@ static int qce_handle_queue(struct qce_device *qce,
 			crypto_request_complete(backlog, -EINPROGRESS);
 	}
 
+	/*
+	 * The request completes asynchronously in qce_async_request_done().
+	 * Keep the device resumed until then, or autosuspend could gate the
+	 * engine clocks while the DMA is still in flight.
+	 */
+	err = pm_runtime_resume_and_get(qce->dev);
+	if (err) {
+		qce->result = err;
+		schedule_work(&qce->done_work);
+		return ret;
+	}
+
 	err = qce_handle_request(async_req);
 	if (err) {
+		pm_runtime_put_autosuspend(qce->dev);
 		qce->result = err;
 		schedule_work(&qce->done_work);
 	}
@@ -155,6 +163,7 @@ static int qce_async_request_enqueue(struct qce_device *qce,
 
 static void qce_async_request_done(struct qce_device *qce, int ret)
 {
+	pm_runtime_put_autosuspend(qce->dev);
 	qce->result = ret;
 	schedule_work(&qce->done_work);
 }

-- 
2.47.3

