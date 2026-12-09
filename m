Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834722;
	b=lLBp+i89N6q+YnU68lYJXq3kDz7E3j7uCWPwOc9e4WhOrBU9Nhm9RO/cfNTcrx9gUPAi
	 cXPjMuH1fmpKFEwSAT8vyeArbB+z7b/zNIy7agC7aITcoiyQqul8Yaxy0/xMl9ow5FwIK
	 PxuoWLM74ZM0dq/5QPSDE7PNtv6PsMnhvj276UTviZt+yx3HEb8MY7EJsXtZF5DTzcWP1
	 B/cxqQmqSx+5160caFwNbf+HI0wTD2PnEGw43vwwgN3kgAmoU6R5uFFzFPLNDCXFrOvEs
	 j71gptE1SrQmqht7XlnjMrv4qlC2vikF5e58SmHHjd1hoacnnMfIRjJwjGYJ5gt0Hng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834722;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MidIfZj2FjhqHEn0m2x8Nuxy/m4c52b5aKW8nhrHcUs=;
	b=kBVmdDiC+HcqK65Ordj4jMSj6muL/yXl/wuiqDWfD8zy2GDknAs3U+4ITERfw2zxXeS9
	 yvCPaRamUFFWVPN21XECfVFdTJ8NALsS7CNThDxMVlg0oZIDGlmOiCjDRxfKdmd62I+7Q
	 zHlEEc52R0KDQeGfonRjpny2LOIz7NOJ+RQtfZN/Dv8AYhsCcbKfUijgWPOLyUIdlJAlM
	 iXJe8YlRVHb26LgqSB8FDWTB8hQXnSM2aQiJMqUzAkUTmVZlConizlzMu/JFbWD45Rzqv
	 JuP62Hmsy3Sgz4Lq3YX+3XTWMHv3XPXF4jgAJbtyicVzlk510wBC8FG69QR86SftA8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LTGalSHe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=acvQy3lO;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43469606A32D
	for <linux-crypto@vger.kernel.org>; Wed,  9 Dec 2026 16:45:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43469606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LTGalSHe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=acvQy3lO
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9FgGCe1114409
	for <linux-crypto@vger.kernel.org>; Wed, 9 Dec 2026 16:45:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=MidIfZj2FjhqHEn0m2x8Nu
	xy/m4c52b5aKW8nhrHcUs=; b=LTGalSHekV5i+sYYAR73KzdXhMuaHUPk4kT0xY
	3AIaNd5W9+GbqLAioJQ6yMpjGhbjVdr+PlE/95M3UmwKgjHlTymQdAGH48sVCRA9
	OaF5V13LwSqZcU0H6OXnKbtPCtTcrmPCfTklwwWe5eU6El6+/kqGWsZQkI0HhR8N
	3Xn22kj9QFuY9WzM0Nk0fUjx6TKqVE6wBIeVo/5bINSXjPHu8LcITjW8VdIn/kXH
	0uJajR4EGUWaT+ALpP2e1mONqsgDNV/V159P/2sexz/hrzJrTixNtdwKIYETqgSY
	y/2N5vYK7z1++nDvB5i97T6wGTbQb37nQhdpu+UUqy89ZmHA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8mr8jxe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Wed, 09 Dec 2026 16:45:21 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55d2c5f10ddso18165581cf.0
        for <linux-crypto@vger.kernel.org>; Wed, 09 Dec 2026 08:45:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796834720; x=1797439520; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=MidIfZj2FjhqHEn0m2x8Nuxy/m4c52b5aKW8nhrHcUs=;
        b=acvQy3lO52BVwGnONVDFSzF7Z8RGr6C8++9T0tf4O+i2YQIqjxCf5Eds4BwEz3UFFT
         8CNcB0y0FUdNfhstJ5X8oQjgIE/kPAHiBD8CX0VF13ePDINB1X2gP+otJWJ1ncIY71Ab
         cCRjPnwK2YdcALBdlfUcgGhg/Da9wVFfzLqZhCWAS7G7KtaBKSe4/nO20xgpfIDzr4uz
         Up7aT5g42JPKfSeXeXxmiAPd1WRyfZtyKutjurXadHpd6S8399Jj4Zn4o9A5wQtHUV6k
         cQvMdrvYpBD5xVlpm4f/ZFLYbvu1Vqtmt5yhViAlt/ignC5yQ66V3nGNcUk8JDnF2ZHQ
         9WkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796834720; x=1797439520;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=MidIfZj2FjhqHEn0m2x8Nuxy/m4c52b5aKW8nhrHcUs=;
        b=B5FKmMCCqHGsM72wrsqu+K2ZKPYLJd5O3LZrtdXFnvyhuNBtxDZZRAGGVJ6DI5KrXx
         245TOuDv58xvExCqxB072aozB7ufurf/5upCPfyU6n+ztEP3Mz35X0bHdmmgIxp9/67V
         t6rH8VlpFLIGMsPb2xknZW2FfYLC6xP0B5rn09QiHuz4FGiIoV2cRnQllIr07rTpfl+j
         p7JUcju8rLS/kP7mINjWTprbRhgHUIRHEFc1O1YKner863tFMT4o0G98pLRzkcf3kLgM
         mPETOSm4G2irvRi5FTkCBlAzQ/GiTzHKBTzTF+nnKvKLLVGDo+EH4bGHRP7vIXA1fiHs
         FFsg==
X-Forwarded-Encrypted: i=1; AL+hErGWQ08H7oGddqD5lBhb9g8CJnMpMu4V2OAv3wnyLOyMMf4jMQ/pK1hlSNBUDyYwBfx37tW9rtnpI6VNe9I=@vger.kernel.org
X-Gm-Message-State: APuU4Z/y9NqpoSfcPHO5BxubpfiPLnfyGh91NG/Yq8ohtsTdWu0MJovE
	vaJ6nZGjHUFXtnnQbFFaVL6P45Cpc4ea8nxT0r/b3P3VPPJSHXToCtvQMVsvvreH66C7/x836F0
	Ghr8kXw3Tcw1b8YaeIiPEIRT+dfh35qoQw/ox+Xyn5I2SDInzXpqpNSPOmCbszGX7Dds=
X-Gm-Gg: AZFdTZcjAH6/Cgi7J4zwkJQNVdC+KChulufRyqE2sPM/+53PuZAzgRWGWvPk0ugLs2u
	/XYGhRF+xtTReFCf37/QZfMLI89P48eGdk6BmIbySs6aTWXsCJM8lcS3GAsZZiXpRVeSYEt+uBt
	8THlS+41Btup9+G5l5wM4p1ftGpZ3Zc5WyGmd9ezj2KpP7WSdlAIVS9Kbo95PaJvwzp60Ydk9/W
	ZRz79AdaceUng2kT6bYbGW5xEJHl1ptsesqCQR5JdwRQLkIRB+DMkkHRQiCfIyawHIgPVCDupq+
	iHz/c0M8lgiRf8QGpXT2T74DNylwj+TCOUwALJOWqiTbg3YMIeTFxvjUOFlxElWBnyHK45w8sDA
	wxexaG666RfiRavkn5Ak47Ie7IEX9+5WMkLb7LS/lpRbbEQ3dr8XxRhn7qD9WK+B6LfIgNPevcZ
	cJWd6tGeUtr0dtyQS9o2yinVjUP+iDPUjWArsryJLe2lc998xxuJj4uaQ2Vf/1O90=
X-Received: by 2002:a05:622a:4d4e:b0:536:6013:bea6 with SMTP id d75a77b69052e-55e7d957a0amr49247921cf.2.1796834719116;
        Wed, 09 Dec 2026 08:45:19 -0800 (PST)
X-Received: by 2002:a05:622a:4d4e:b0:536:6013:bea6 with SMTP id d75a77b69052e-55e7d957a0amr49246791cf.2.1796834718357;
        Wed, 09 Dec 2026 08:45:18 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc19de282asm404905e9.2.2026.12.09.08.45.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:45:17 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 17:45:12 +0100
Subject: [PATCH] dt-bindings: crypto: qcom-qce: document the Seca crypto
 engine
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
Message-Id: <20261209-seca-qce-v1-1-54d51b39df7c@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAJeFGWsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwNL3eLU5ETdwuRUXRODtETLRBMLIwNzCyWg8oKi1LTMCrBR0bG1tQD
 5W8v+WgAAAA==
X-Change-ID: 20261209-seca-qce-40fa9a482078
To: Bartosz Golaszewski <brgl@kernel.org>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        devicetree@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1042;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=pMDC+AQgr31yX6BsoMrAT2oWHhX04qRKXiVDMknsS8o=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGYWcCPo644COZvFhi4mVXB0XBJVUWrWlQUWUv
 6m/vJjGaliJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxmFnAAKCRAFnS7L/zaE
 w5DhD/4lXL2w/EyIc4uxFp6Q9TMHPYUbjGnBRxxo1cXfhwXEKNpGFIgZ2Kmyf85lR3FqlfM7TET
 oqtWe4GCAey87YtJYE+8rM9lqDb2MgM99KzA6WqpLDf9nkQSJHJ8Lf7c+YVtNgOxzXEt67c16IJ
 l53GOOrfy4vyMEzpYHoAv6YG5lSH++daXWwea1XB0lpVdTdprqHQ0xyuvqVz6f+iTViWC/Ce5MG
 znMx+aMVw8NlL3m17/mwU04CeOM4tv2iMLmnLU3lF6U9lRcWtn6dUExJJ+o6G4M7ITHFulwgrCO
 VwE8OMwTrBo6qje06xC5UHLjtart04ivh2oWOKjbBg38KqCDH1zhrU+VfSTGash3S1uIuzbD0N6
 w3kFbhglXkxazs8Nx68TG0PmzPnSMusABo8S8SllVK5HSTZWIG8ljPBU4vIrLdLBqjAdtw2l9df
 YsbO/bwX92yuKh//hUHw/1oLHEG/yMhDxoQq4CVP23ST9mQwsVPeBBgVLUbFLfTh33ou7veEwN4
 2gwoF74/J7hrrQnEr/b9iNtiuOCVEkKMfCwPyHhfkx46syJ6RfdP+nTxhfF5hmmLCQTRN5DzC9C
 bOW2imhgzC+gSHL8Dujype7Qlc97nO+WMCdEYs9fA5POUXuSEGWCoW4MIl4uuUYvj3JErduSjSO
 b3iGX6W4XZDH6Ew==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-ORIG-GUID: 76abvVTPk034PO-kEW_6FRlMuRQ7QwYv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2MiBTYWx0ZWRfX32rMQCGmq6OC
 WSGMZcH8XlSK3i0eVYsQUeASUWrJo0NfBeFkXu6TSawB+pLhMDy5epg7evLgG9QZVGrG0o+kqp5
 e3SSXhrbStGNVEuGNOtViswhMKQB8g4=
X-Authority-Analysis: v=2.4 cv=Z6V5j3RA c=1 sm=1 tr=0 ts=6b1985a1 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=h5gHgxiVUI2Gz8ihmKQA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: 76abvVTPk034PO-kEW_6FRlMuRQ7QwYv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2MiBTYWx0ZWRfX+hWnw/lngKQo
 cX5K50eb3BtCGLb0o7DfX9I7kWAXbGMtRKUfajA+3IjFJwYou9SRncZX3rDX5nVHSRJKvVO92Sh
 JDDjrFE1Cu7fs5dWn9nC36TNCEB2LafaTvahX7UexkgVB8h+6GqGtrgZA7J5ItyXElj58ZMug54
 PKF+k+LPDqmZzREcvrog7ul1vP67FKJmQRdWmXosAvvLNoHTQTZZsL4h4FGlbXDlytIIgxgwmo7
 gYv4jdvMeB5rzK7ej7cPrN6IoKh+ad05ijpGdJMLTrIVU12cmN8l5OIcxCQvRrH0zbP/AQ31IY7
 pefXejc+ae3jc0JbJ5ZIrZTmH8uo+0UvF7NW6jgE8EHGX5Ov+BNKPSu7QFWdGWg5OTKiRWIWbKT
 Mj1drekVGkD/MTNXQfg5ow6j2PfLitDZle8lHPURjSLvw2LdwXHt5j3Bt8BcC/4gJW2e0TMRqYe
 xdFpHs8mTb1vnB/Vbww==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 lowpriorityscore=0 priorityscore=1501
 impostorscore=0 malwarescore=0 phishscore=0 clxscore=1015 bulkscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090062

Document the crypto engine on the Qualcomm Seca platform.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/crypto/qcom-qce.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/crypto/qcom-qce.yaml b/Documentation/devicetree/bindings/crypto/qcom-qce.yaml
index 5a653757ee752b004d1c9778e512b74ece469f36..f0aa9612895a02c98da5bcac1faa97ca5aa389e7 100644
--- a/Documentation/devicetree/bindings/crypto/qcom-qce.yaml
+++ b/Documentation/devicetree/bindings/crypto/qcom-qce.yaml
@@ -54,6 +54,7 @@ properties:
               - qcom,qcs8300-qce
               - qcom,sa8775p-qce
               - qcom,sc7280-qce
+              - qcom,seca-qce
               - qcom,shikra-qce
               - qcom,sm6350-qce
               - qcom,sm8250-qce

---
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20261209-seca-qce-40fa9a482078

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

