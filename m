Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796724912;
	b=Hqn4XkFSGl/eoIBVVYAhJ1TWPTqrClsz05jDI1H6jhmZvGFMRJFZuVDi4h888F5WxJ2L
	 hpxs7+fz7PvHahisWkFTIcY57yfiymLzuaJnw/K2NFIa4pOgVgz+ceYeOR7mEGbrBmwuU
	 uDAFSR98ILVghFlMHuzZu1LE4DXMUt2HVFZG4MJXtN8q0gJiHVPmLYlBKgxbSOAI2NHHO
	 Ah3+IQkiwqzv3J0JjDLgpSWbeeTOHVt2i7vV8cQp9OvR8raOR3V3UL0rKG/HZnWkrTRyX
	 zLWvtNMm7g3FSgsKR1rTWvOEjyvc02GZpy3AcTrq06hWiin/OVOx7h/AocIo10kgzCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796724912;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=UWnqrXiUPvQZ3XkzfSK92GVYAfBrsMcirTVU5SNj9P8=;
	b=FsLGVXDSzmt8WnnrO+23P6kAQgc28Bncn6lCnGR+VjlmIh+1V69lCZ4RM4tfVLtZ3Qbu
	 Atom2vSeaxv5cPoP7lkEb/gkEv8PidCIvKotU+TffRYYODc+TRUXNOwqwE/JNp3tbZKkM
	 WMRp8l1LdY3x8Q7/uTuGmwxsd336q/NKY6hAJFiEhE+aIWKpK+v2QNHa7PBKNMa2MpefV
	 IMIIbBpy9bDwbtgC+D41+hMppappx6OeSY1kQ1id6wdA/QIAqJf0xrPyRiPM1cl6KLnUb
	 QHB39X2kPtT71h4p/P7es0eII5EU66Uyyp1OpBwqOB+VCdz/lucFU0I7rgpBnQcIpAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LPBGOtZ7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="A3U0/ITa";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DABD3606A33A
	for <linux-crypto@vger.kernel.org>; Tue,  8 Dec 2026 10:15:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DABD3606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LPBGOtZ7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A3U0/ITa
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B886rhl1745612
	for <linux-crypto@vger.kernel.org>; Tue, 8 Dec 2026 10:15:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UWnqrXiUPvQZ3XkzfSK92GVYAfBrsMcirTVU5SNj9P8=; b=LPBGOtZ74dgjMGa6
	EoRYBdJ6fiB2RsXoIgffzn0iAGf5cbkiAaMeYx3K3+1fpkJJoC2A+J3xp4HlroLg
	4Rl8W309DxQ+9juBk7ZpCsPD7WpNaJG5HbHKZczuqUyPk5Jy6oAbwxhDrlmxstCt
	kqnK5aeaQWZHxOLu8J0D35SVRmXjSqRn1ssNNY+iMkwuLKb0zdh02F6QH8wEe0IJ
	XXFUc6efTrIG48P7EtZNQjBV7CUNO4jCQroS4LzcXdnrKMOCD38yfPi9Asw8zaMT
	vVCGoOpRN4MIt2b63zum0U6ZOD7rvu9K1vsMNOq0EjI9P2uHtDKRTFlBo2irv92I
	z4zZrQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3erf6k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Tue, 08 Dec 2026 10:15:09 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f26dd2165so1149103885a.3
        for <linux-crypto@vger.kernel.org>; Tue, 08 Dec 2026 02:15:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796724909; x=1797329709; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UWnqrXiUPvQZ3XkzfSK92GVYAfBrsMcirTVU5SNj9P8=;
        b=A3U0/ITaEuVXz8AL+BoiCnb2fVP1iPix+wojuO8WUL8/vvlE/IKg3Dm247nnOgDH0w
         bzsJq7M7SKejKv4DTMtdDzRqmPL8VsmRsYrnK9BAa0B85ZG6CWHFvAoSExNd+GLPpHzK
         ZXe896StVp0HWKNEKaM39UeAZ4MsgpI09G25w+kSJ81dwp/Zi642sNKRZme8D/7I71Y4
         NdytWrLljcrE9guJ4ke9A8AIkHq2t6we/BpGyXap+B9FkKd6rHjCoYw3O9Zt6135jvBQ
         ah0GwaqEIsbTOHT365WEKsF5nxzeQ4dZKCun2yjnafi1XkkJt6XPdtCR/VSfYgVVjwI8
         Xbpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796724909; x=1797329709;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UWnqrXiUPvQZ3XkzfSK92GVYAfBrsMcirTVU5SNj9P8=;
        b=mzt0oelOLzfRqKDFJOknQa6NF9KXtcOxsk0GljZW8ORXaDif7BaC2179QGSkaRIy+p
         JQZshbiMjgClrK5kegZOgMhhe9IJTsckV3xuzTl3WDq/xw4hUzSkZjf66VAjTAvAghPM
         j9lNEPLfgBGPa1qllh+N+hlrtk+XKcAHMxQa0NJhphhxjx0zm3Ug1wq9XiiI8xmu7fTJ
         UiVO31PjyownHHICBJm4AvWxIovGw+2GuEUjLjJ8yDgKdFAaOsOBaOC+pqE3iNMzn+hl
         T9uPZvPXmFOFs8uHSXZmx+2SU35OWQeIc3ORrzyUjTlIO9hBT8o2o4n6Y/VRzIgnPSVN
         b1LQ==
X-Gm-Message-State: APuU4Z+zH2DOj3of+y4LJuU5fQj6Ogi2AOPFFihM9kzyP0pKBq+PuGF5
	Lar3xo05EzXfQdX0Q/wewPIcBxY+rbGpYOCtrWFonKbmawwL6tIUHGnuDRwL1l+T27yHe8g1P9l
	gnXH5Bry03f5WwnyHXITlCitagr6HfJQXE9+0xDOeyZvBAXzMTRofJI0PwOlOLfLpb1o=
X-Gm-Gg: AZFdTZeRH8YEeD6Ah2GoUtqWYxLg1DqcYFPPHl29YNqW4ZH9F9IzWSLHQHdothlIRWE
	fdZ8sFnEMc4dQrrcffK8yxmfSImkRczfEyU7lJWXR1kkPL0d6IjzJ+KQDzHTLZZlMIBGqY/rGlZ
	PjnF5a/MuVC3viqG55HAdU+cldVHPU0DqE3iiCscOvJRxsfGvFfaJ8Mpe14i8yrP01oi7WM93xg
	fFS1dXxtlntfyfwNQPT5buduheJ3eSOdE1dhLMNG3uCrz1s3FLM/TeRqc/o15RX9h6D+R5+7/fv
	rA2R5kxwjDegp5wl3/I2QSXHbiVxiLaR/Pn6Yd24b2440c3HTDaTS7K9qlDZMMCY8ngVl+2CpJJ
	niIBTI+1FBSbohqYTzdckAxWdYTD6t7ERHLwkGU3UQfgsjIrrwQNA5fQu9WvBTEyrtmXT9KFKEA
	qK6t+evwCqKn2Er+uU0CxGSHYJIxvrLQDhQeVrGK8mMS3oe4Ey/xitEDFJj+wiHNM=
X-Received: by 2002:a05:620a:7083:b0:936:ab1f:6aa4 with SMTP id af79cd13be357-94a826b7a0cmr1886895085a.1.1796724909020;
        Tue, 08 Dec 2026 02:15:09 -0800 (PST)
X-Received: by 2002:a05:620a:7083:b0:936:ab1f:6aa4 with SMTP id af79cd13be357-94a826b7a0cmr1886891185a.1.1796724908503;
        Tue, 08 Dec 2026 02:15:08 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c126fcsm54133555e9.4.2026.12.08.02.15.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:15:07 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 11:14:59 +0100
Subject: [PATCH v16 1/2] crypto: qce - keep the device resumed until the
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
Message-Id: <20261208-qce-fix-self-tests-v16-1-e3e69a35148c@oss.qualcomm.com>
References: <20261208-qce-fix-self-tests-v16-0-e3e69a35148c@oss.qualcomm.com>
In-Reply-To: <20261208-qce-fix-self-tests-v16-0-e3e69a35148c@oss.qualcomm.com>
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
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrF9ioRpXcArRbDwJR8n7Vl02JMWdesDtxY3gay
 KbwjTm/5wyJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxfYqAAKCRAFnS7L/zaE
 w6fKD/kBYWaqzLx3LUa1ui/Jy3uuI3cSCN5UqmeUrrVtXrFWJLxyOP42cfkoyKr0PeO6zyk+bK7
 gXzKYQesII7DrCgRBKPxP76/4IFhnvA5d5U1lfALW5MxE1dk3tr0LohPQE9DWFOGrUQiVbK6k30
 BIRcf470F0hEfuC3oiEYJ0O2TT3nMNHHX9CS4OHo8Sb+CwFO8B+wNhZ5Q87tXBxWpGEPsPI0S0Z
 ZlVZn+/8eqAci3vGaUhDm990NXHEETrfbgpWidewspzvJQRrCYAC2BP57yfvxpxHrfJKNkui+8P
 2U7ASiIo8GogW22aaVsfVGvbF9VAuV5gb1JbHAcbaJhCZMcQi5639uAzIQ6eKMdK/g0NJOTb7j/
 gKt91lsoQPwdkW89Ne6LQo1NOAPprZXDPplxFINuGlwXuYV6frJnchZ/PneJyaaZ8N9ChI2GvS1
 a1JcnGoNP9od8c2/3MPl7XpB3+yA7EflUuQeD/SEy54z0cr+NHKFE52WepHyjS2Td3fRxoy0k3j
 ed66XkMqHDCmj9kRpFFo81T8ICag6qSYyz1FHkMORnNJeZYjv4DFdZQpubqAJn2IPB0SjiE/skP
 Jd3g6z8NtUAACMCRjUFC0ETNVYL4cq0L/sAO+3hphMJDUU56ZlogDanILmgIJqZcIWfpP76ZIyH
 FPns0Kba7iicfSQ==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-GUID: 0P35US5pmQokjUQu-Or5KHWtWOIhO279
X-Authority-Analysis: v=2.4 cv=QaTzLcbv c=1 sm=1 tr=0 ts=6b17d8ad cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=TP9iFuVVejLwt_J5TtEA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMyBTYWx0ZWRfX70Gc8tLgOcfU
 pAeGzxdF1MgcGko0hEleysCObnQ6j9ml1/v7N6C53Ztf48dnopPpCBwLkX1HckNUyTEZMpMgnnG
 OJGXN1/HrGIGrG9ga3XR86d/iXhjcuc=
X-Proofpoint-ORIG-GUID: 0P35US5pmQokjUQu-Or5KHWtWOIhO279
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMyBTYWx0ZWRfX+hKm3A4eSuMF
 pPfTxFxKHknhGIR/gAmCnLfneNI+UiVOT3gl4Z97Zils7XWpqPumo5N9nLmD9BiiHSWQtAcTZZh
 RLW4fcZZr9wQlAALR5m/zOdTfHZ+AcLVp5gHeCbrQc2krTtKSJeOFnsXViFqS5mj53BSh6SrrZJ
 3wgwYie8ryl9vGTUJYZBtG1hvcGh9I4dmPXNa4A4ee/hA7EeR7IoybM2zrHVcZySXZ1RMr5ccyF
 /QkBlSzxw9ZprMGiZkH/VM9Db8grw1y1c6/d22wQnQRf/NuWCfYg0C7pf1UfaTqNBLZJxDrrprs
 clxN81IqJpMPjHh+ur7hUO7qi4vinkwa72bfSn51PHN74HfIdBiQQch6/oNr5C400vaGzgJHroC
 nNKn0rYV2u2KOu26g1Blaj7WGN4up4icA6nrL6Ltzv/5C+D9m7JmMLgJy2PMxziaz/K2pl6MBlo
 Je3AGItu3GEJq3FX3bQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 phishscore=0 bulkscore=0 suspectscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080033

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

