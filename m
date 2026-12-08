Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796724909;
	b=TOblOBt8aZZ7IzXCop8PgbUnZOJZA6xyoZ1jKTILM+Ee+Xy1fZ2YOFvWB0HeYjAMH0lR
	 FxlqWQ7+S1r5zDbxp2+rWCHnGkI66N+QbDpcuQ0td+HHKzaZlr0CfeLkDV2zCeua6rnu/
	 Mz7O8CyfRrg9gbxdj1Cn89pkPpdp3vGZeBC+ccQPkXw3zulROmBA/8PVV5cAfs7vx6ykH
	 3qc6i/hi3RvaWqiavB72G69/1EP+YGWfOQh1hySMRXTjePaK20erV6v8zQVQcunOzmJ7R
	 1QW+C9iCmoY8x/3paBVG8sQDfYqBS7UygiCUMAEv6zHjVXxWEA6/Z5uVzcS2Piv3dNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796724909;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CZlOCy06lJzoXJr2NGzM3uTZufQ6nUn9f98ZoI1RIXo=;
	b=m6cDNuWFcCNFD0CbBuGWLqdmYg2Lo82finlBJUzgvErHuMmWLl/T7+RzM9P2UHFgyk/w
	 Vmp+aBFTdheJkzoW7wRim2BQp4W5qCXZnJf+WqrEEyyZIJ78Dns5JUuD3gM9rSg9Qf/ss
	 0I8VoDDitT/sQOTeSiysDGwCEc0iI8AY0EoN9boGGxvjH9uIwV9h4aPyIZ74JQ+T4YPkm
	 8hu8qfz0V8BuH+mo4Vovq6CTp6YX5noZKSSIonti85+Hb4FaAeHXYSDDcM8IMwgn0BgAA
	 4NpzJ4BUovOxUExFc8xskGQxySOjkuhBG/mCum8hvd6NzC3QpKIddKYewlV6WdeYPhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JuHukgJb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V39iTppa;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E80D1606A335
	for <linux-crypto@vger.kernel.org>; Tue,  8 Dec 2026 10:15:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E80D1606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JuHukgJb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V39iTppa
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B87OHs81432308
	for <linux-crypto@vger.kernel.org>; Tue, 8 Dec 2026 10:15:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=CZlOCy06lJzoXJr2NGzM3u
	TZufQ6nUn9f98ZoI1RIXo=; b=JuHukgJbesSWGi0xrd53cHbxSq8pCFl+K5is0a
	oB9RuC8x/gG8guzdqxIwD52aM3aGVMPALnzkxNoReyr5aGackM2//UY72vYkJt9t
	Vgf/9LLAlA8Nl6gWaCutsLLd7aq1lc3RQzTJbkuPlu6AANsV/yvFQXzyqjJtKunb
	PPSlwj1D/4r1MTBChdpK5X64f7JN3/zZPRWEif/DYVCARhRuIFA6FXe1/6z9sdt1
	n1nKSpeg6Ioa3RxriQU+5dVdurl5YGK06FjvRydaHeShBdLvcOG7qlnmg4PO3u0L
	VYY6tx15dl1zk0VZs9lLA2UHA6bIGef6g3y+FmeHRvsZ6IRg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jedfp8mfb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Tue, 08 Dec 2026 10:15:08 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-946038e22f5so138475985a.0
        for <linux-crypto@vger.kernel.org>; Tue, 08 Dec 2026 02:15:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796724907; x=1797329707; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CZlOCy06lJzoXJr2NGzM3uTZufQ6nUn9f98ZoI1RIXo=;
        b=V39iTppaU6UAiCp5dZlWwjJJ2tnzu79sAlQ0k+CuxsHsIenLVYye5gfJ+rw92WPcim
         UMqQLE8EZO6ArHZrx3Px7k2KgvUkxu3RYuIjnEIobYogcJrQ+r7kdpjRZxLQU7DHWBtU
         qma7T7R604ubd3abkRPQxpVs/qZ00bnl1LZx43MiQ9qBmV7mu3/4MkF/0NcEaIPe1zSv
         vs5xYR1uB5ncpbIPK8zeeE5PKrqH2flQJvcxMTLgjBDSbBZS1t0F+6sNOch2ElceIDFj
         Q+Iqd5kaAa2QhT9ciIOmpesm5HpuEUen2VvRakTHso+QikDLSq1iWr7p5FwHIGUZkFuo
         cCow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796724907; x=1797329707;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CZlOCy06lJzoXJr2NGzM3uTZufQ6nUn9f98ZoI1RIXo=;
        b=Eh/7N+vMetzRzl6rSyRAB8gN8+WlfnYguzoxGMuNRdx1gqnscY5vhz8tgASQBk4iBu
         ek9j2DaOOnq7D9NbBb3RjlTF2SCNLoqdgT82ELnOcV4IHKgpaFc3QJxjmlWN0xuMPT/e
         e6PvkLMLzW7OCOYKg7FFbKrWmS+u2KR/6jzLAxysACHBBQMN08cbFgrj6qYKCXmCsZaZ
         GFZhxZInPk1Yff0n/J5Fdi6yNkeRnCfQghKH/EeMFZk+qB4Q+t6EaEgBCpY0lhkVteYJ
         M3ubtRl4Xhmynx+rNeaUFjPKlOf/SK+pamrAhbVVePWNQ+v8a3zw4wIq6wQbiTGWNEEp
         Cc1w==
X-Gm-Message-State: APuU4Z8mGRs4RshNojqVVRPt5xyOyGo1pgE0amit4VCRGx6/SlX/0ycA
	8zPwxHe9/LqjhwJDSi8slrCZMjBUBzyX0m3Dof1Z2JzCSp+pMNfE5VmNuSFuug9LunEcSFtu6WA
	5F8dWejjK3SpGqhhZr2P5WTtY47HqfiA2Il6wcPbgo3UJd0KZhbCyBErcDf4mQOdFhT4=
X-Gm-Gg: AZFdTZco09/bZO1SxMVcb6Ie+Aor4zDe4p0H/yZ31cpzspVIgryc/AJbMQ/lS+nd5aQ
	KVmu7F6zoVQ2RmT/iSnlyQ99l1JSnrG4TESTEj2NNC3/Z+QW+gfP0ANHePziAGJVG4i2MIyqpH2
	cK/foFWtiH60ImZG5HYYmghe+2p6rNUiLEpkFz+hF5CRPRkBCu5ctawl/0ZS7wFxQYbTiVnP/QY
	QltUg1HAPeFfOIij34LAjkZU89Ys7PuqtQ2L7Au/137WqSzY/4FXZr3SAzxNULsbSAqeNn1uhrK
	ckuYJrGXbWdpP4iHlFvo4sm6mbEpYR3lvN6VIq556QfAvmU6F2WsgB4Xfqh2EaYS0Kv1JSb8eft
	hzEp4NJOUzNsz8GEfZXFABkcnl3zKdWXuW4Q4OCO2U53zoIJaDBUWyJ78GJVijLe4N0xAVBosMf
	6NJT/gywZ+5LLPvhCkEFjdDKHogypq1/cVQVq5DqAqPkHQHtgiD+rvya2ZDLzcf8I=
X-Received: by 2002:a05:620a:45aa:b0:93f:707f:28d2 with SMTP id af79cd13be357-94a8279bc16mr2045267385a.26.1796724906950;
        Tue, 08 Dec 2026 02:15:06 -0800 (PST)
X-Received: by 2002:a05:620a:45aa:b0:93f:707f:28d2 with SMTP id af79cd13be357-94a8279bc16mr2045263385a.26.1796724906462;
        Tue, 08 Dec 2026 02:15:06 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c126fcsm54133555e9.4.2026.12.08.02.15.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:15:05 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH v16 0/2] crypto: qce - Split the crypto driver into core
 and crypto parts
Date: Tue, 08 Dec 2026 11:14:58 +0100
Message-Id: <20261208-qce-fix-self-tests-v16-0-e3e69a35148c@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAKLYF2sC/3XUzW7cIBAA4FeJfC4RMzD89JT3iHrAMDSWkmzXb
 KxW0b57x0na9QEulkD25/nTvE+N14Xb9P3ufVp5W9pyepUDuG93U35Krz9ZLUUuJtTotAOtzpl
 VXX6rxs9VXbhdmrIRay3INRJN8uGvleWND/Xxh5yflnY5rX8+frLhfvuPox63odKq5AhQIaVi8
 eHU2v35LT3n08vLvTymXd3MUfJdyYjEOeNsC5dcy0CyBwmxK1mRbA2SaPLgshtIdJO8dl2JRAq
 uWge1QsA4kNxBGmTn9piIvKfKVF0eSP4mxX4DNy9SLnNBDyFVsAMpHCSErhREAu3J+OBi8qPex
 aPUr3gUaZYB8BbZx1QHEuj/FGgwXUqy1oqkb5hMSESj/ABuFkA/LIA9ruCSI2YvqY4sPFjYLzv
 skz5TwmTtnCnxyDJHqz8MkjqooGenwUeMGkbWbdglrH4TYZ92b9BUTdIB0iOLjtYgrn3ejUebr
 c4h2F7tr59LY+Xzm2ygy9fmuF7/AnJni2efBAAA
X-Change-ID: 20260610-qce-fix-self-tests-492ffd2ef955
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
        stable@vger.kernel.org, Pankaj Patil <pankaj.patil@oss.qualcomm.com>,
        Jesse Casco <jesse.casco@gmail.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=6359;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=iQMq/tm6/LtF6q7r8j/R2lnD2Plk2O9WRqEWoTu+hhs=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrF9ik/Udum44+1z+GRGxrt6XhFvGpXNhjwDl5i
 7mmJSyxWSSJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxfYpAAKCRAFnS7L/zaE
 w+B5EACK7SX9jkpOg2sy46x5yObSpIW2ZRtUeOzn2m9OzA0OSiqHnVfaB5710/UHkQAHGy61OCv
 vArujC5LbjTDcH4tV0rsjv8P7fP9EHdBAFak7F5g5BzrUSL5Mz5As5MdR+s+okOsPxp317hJ4ei
 sjulNYwokwHrAiDrVFmsdBL48Chw0X8gHFhmO4FSSUfCPDehoveXD0fB1fOExq4hzC7MceQ4Bbx
 r80ssCbRgJX5d7pspPgGIPJSM8OpGWPu4u4MJspPT1Gr3gnX/sUKn/HNaa9NIYcLjLBv5jqyrSS
 PvNnIBe1qF+MhD/jwMl4AiPUEfxR/yhrX38/2dmS0elXLvCv/iM9jaKggTS9+3ekY31pMsQQUlV
 YZhetBIoC11wCawTWbweaIqSEzJFPcBZ/Pj01OiMd5T8UuwaXzzcd0oca9yNl2pKXZDDQydiOKN
 8c8pONBAO/831r/hTE5rkWKpcauUAqFEM+TdQCOeSkW90V9W/F5NYdWuWe8f3iEhXiDXEv8JmWy
 cW4meI7tIA5wynDBHYkvB2wbvEzxaaBAsdmVvZMsiQu0rXeN5Hj9BBmnBeOJ23rOvDdv75fn7YY
 JKXjvQE2Qat52ThUGd2m9VjTVehxac672l59Vczi/vXBQkwcSmr+x4zUKhjCkI0KlUNDZ0jOaPK
 8D4fxRgYwozD5oQ==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMyBTYWx0ZWRfX4u+WQrXUKATy
 S//wDZ1SNr+2jPseax9Rjmvh3t2t1oleGQ1M7NyypA+9tZjsZ/FNfeq51MqX9Hxl1zoQT3xsP4z
 WNoZ1iNEyHIBpeCOpRea42VGDJ6wX+8=
X-Proofpoint-GUID: jqKRJFWqSeHzVoGY_qeM1sOsylkl9nHc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMyBTYWx0ZWRfXw78eTFxs5rG6
 vPnxs2gjrfgyR2rv5xSq6PJgo4DwYMPjIqGcvgTo6ExLHxV446WO0R/vZERwKrXKBMXC/ykOvYN
 Xl/oZC6hcz8yyKqYfiuTfsf9hArYiinhNrS97o4dRs59ZX+/HE4mgwaSIj4gljpBXnuCRCQCYXN
 rZYF/i0a6oa7mhsjOEWap3QTzheFU9N+tIDBQu5bQsKEkRmaOSAY/+49mnEEHVQzZ85Kj/zoeDT
 ToWEb7j2yC+PN1kpOduTpWbwld/E4oQCS4pAKAHuhHJXq/xvNC/ZrMXt9oC3LRqIadxYNjW1Su5
 /+RDjpOKrFGa9IPm8RYv6qWNJPnCliEUsM1i8Lc/JaZftSKcxn+DIHb3O5+kafjaJpAqU3m7l4s
 g9raLrf/wZuT4pNdNyIzgkG70iAJG9QwoREt7BmXos5Ok7eLS+M3G581uEBZqRs79aerZzGEUnJ
 RzTgODq2JJ6WobqCm5w==
X-Proofpoint-ORIG-GUID: jqKRJFWqSeHzVoGY_qeM1sOsylkl9nHc
X-Authority-Analysis: v=2.4 cv=CLG/zhrD c=1 sm=1 tr=0 ts=6b17d8ac cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=nZGtZXnjFvD74xmPzsAA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 bulkscore=0 adultscore=0 suspectscore=0
 impostorscore=0 spamscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080033

Most users don't want to enable the crypto features of the Qualcomm
Crypto Engine driver. However, they still want it to scale down the
interconnect votes to 0 when unused. Additionally, more features for
this IP will be supported in the future (for instance: for secure media
playback use-cases) but this functionality will most likely require a
new in-kernel API.

The best course of action in this case is to split the driver into its
core part and sub-modules providing additional functionalities
registered with different kernel subsystems.

This series contains a single fix followed-up by a commit spanning
crypto and soc drivers doing the actual split.

Merging strategy: with Acks from the SoC drivers and ARM-SoC, this
should go for v7.5 through the crypto tree.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
Changes in v16:
- Grab a reference to the parent module to prevent the auxiliary device
  from being removed while crypto algos are being used (sashiko)
- Fix Kconfig helptext (sashiko)
- Link to v15: https://patch.msgid.link/20261207-qce-fix-self-tests-v15-0-3724c40c8844@oss.qualcomm.com

Changes in v15:
- Make the crypto auxiliary driver depend on the core QCE driver in
  Kconfig (sashiko)
- Link to v14: https://patch.msgid.link/20261201-qce-fix-self-tests-v14-0-7323f051aa50@oss.qualcomm.com

Changes in v14:
- Remove unneeded MODULE_ALIAS()
- Default new SOC driver to 'm' on CONFIG_ARCH_QCOM
- Split the runtime PM autosuspend fix into a separate commit
- Link to v13: https://patch.msgid.link/20261127-qce-fix-self-tests-v13-1-80b601792901@oss.qualcomm.com

Changes in v13:
- In order to keep the history bisectable, squash all 4 patches into 1
  and update the commit message
- Drop Konrad's R-b as it only applied to one patch
- Link to v12: https://patch.msgid.link/20261120-qce-fix-self-tests-v12-0-b5a2a44bc5ae@oss.qualcomm.com

Changes in v12:
- Correctly check the return value of __devm_auxiliary_device_create()
  for NULL and not IS_ERR()
- Fix a comment referring to removed ICC code
- Assign the auxiliary driver name to the auxiliary driver structure,
  not its embedded platform driver
- Link to v11: https://patch.msgid.link/20261112-qce-fix-self-tests-v11-0-b86a65ee7107@oss.qualcomm.com

Changes in v11:
- Rebase on top of fixes queued upstream
- Drop Tested-by tags from defconfig patches
- Tweak commit messages for defconfig patches
- Link to v10: https://patch.msgid.link/20261013-qce-fix-self-tests-v10-0-57162a38a554@oss.qualcomm.com

Changes in v10:
- don't pass a NULL buffer to sg_init_one()
- fix byte order of the imported hash state on empty finalization
- don't recompute the CTR counter in software for every request
- reject skcipher requests with a too short scatterlist
- check fragmentation for empty CCM decryption requests too
- don't use a static loop iterator (duh...)
- initialize the return value in qce_handle_queue()
- Link to v9: https://patch.msgid.link/20260922-qce-fix-self-tests-v9-0-b1aa742e79af@oss.qualcomm.com

Changes in v9:
- Rebase on top of cryptodev/master
- Rephrase Kconfig help text changes
- Link to v8: https://patch.msgid.link/20260921-qce-fix-self-tests-v8-0-107537869a72@oss.qualcomm.com

Changes in v8:
- Add a patch making the crypto driver *not* register algos by default
  but only if the user explicitly requests it with the provided module
  parameter
- Use the "offloader" name for the crypto IP instead of "accelerator"
- Fix device module table issues
- Make the core driver use a list (despite it only having a single
  member now) of child auxiliary devices to register to make it clear we
  have the intention of extending this once we start the work on secure
  media playback
- Link to v7: https://patch.msgid.link/20260910-qce-fix-self-tests-v7-0-cdbd2718af14@oss.qualcomm.com

Changes in v7:
- Add follow-up changes converting the QCE crypto driver to auxiliary
  bus, adding the core QCE driver under drivers/soc/ registering the
  auxiliary device and removing the BROKEN Kconfig label
- Link to v6: https://patch.msgid.link/20260717-qce-fix-self-tests-v6-0-455775fe5f6c@oss.qualcomm.com

Changes in v6:
- Handle all zero-length HMAC finalizations (like imported state with
  data already hashed), not only the genuinely empty message case
- Add an additional patch addressing the fragmented skcipher payload
  issue
- Link to v5: https://patch.msgid.link/20260706-qce-fix-self-tests-v5-0-86f461ff1829@oss.qualcomm.com

Changes in v5:
- Dropped patch 1/8 that's already queued
- Use the pre-allocated fallback ahash for HMAC transforms (Herbert)
- Link to v4: https://patch.msgid.link/20260622-qce-fix-self-tests-v4-0-4f82ffa716c6@oss.qualcomm.com

Changes in v4:
- Remove remaining ECB and DES3 bits
- Pick up tags
- Link to v3: https://patch.msgid.link/20260617-qce-fix-self-tests-v3-0-ecc2b4dedcfd@oss.qualcomm.com

Changes in v3:
- Remove even more algorithms and dead code in patch 1/8
- Link to v2: https://patch.msgid.link/20260615-qce-fix-self-tests-v2-0-dc911f1aad42@oss.qualcomm.com

Changes in v2:
- Add fixes for the full suite of crypto self-tests
- Add Fixes and Cc tags
- Link to v1: https://patch.msgid.link/20260610-qce_selftest_fix-v1-0-1b0504783a46@oss.qualcomm.com/

---
Bartosz Golaszewski (2):
      crypto: qce - keep the device resumed until the request completes
      crypto: qce - split the crypto driver into core and crypto parts

 arch/arm/configs/multi_v7_defconfig |   2 +-
 arch/arm64/configs/defconfig        |   2 +-
 drivers/crypto/Kconfig              |   9 +--
 drivers/crypto/qce/aead.c           |  12 ++--
 drivers/crypto/qce/core.c           | 119 +++++++++++++++++++-----------------
 drivers/crypto/qce/core.h           |   5 +-
 drivers/crypto/qce/sha.c            |  12 ++--
 drivers/crypto/qce/skcipher.c       |  12 ++--
 drivers/soc/qcom/Kconfig            |  12 ++++
 drivers/soc/qcom/Makefile           |   1 +
 drivers/soc/qcom/qce-core.c         |  91 +++++++++++++++++++++++++++
 11 files changed, 197 insertions(+), 80 deletions(-)
---
base-commit: 065bc586f60ad077f3887e9d1ebf3b8b9600aecf
change-id: 20260610-qce-fix-self-tests-492ffd2ef955

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

