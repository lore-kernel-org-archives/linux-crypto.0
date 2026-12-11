Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002900;
	b=A/pQIGW6+CVWTRVVEh2LZcKVdPwQaZzpVpewBjGRIIdUwnDRVLhMWSb8Whvvv/CEVSzS
	 OGaFK+cLmIZZPhnfAdBLwpLh8N3vQwi7T7jwwtzhOl+k8/TTGYNJro0a+XNSSOVIH+u2h
	 yZ81FTkq3BVoEfXb42pSZi5O00Lh4nC1cy6TPhf2jplKDaWyqtLHi8VpTvr51dfnU3I2R
	 whuAlru9dUFCZIPMhRTTo9CaEWKuwHqxEVQgdCAEgohUaR+YBPODEo7ond5yYo5O/pATF
	 cwIIEOgAoJkYzTYtqa7mzzzty4fz5i02c6soc2pBBc9vfza1eCuT2VOKgZpMb2bnNAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002900;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HaOzPLMEqYHvTZobDI7OoVCm5jdgzqMLK+mRTD+JygY=;
	b=E082hgNL++npb9fSpHnnOm9UArtR2QP4DvzKVFgTSaxJw4VZhQJDMMaUu7n59Avr32Bx
	 2Xe3ymLhBJDEPoyaAJcvY0fjv8neonMtda3qwJ5725gJOI97sytk3NvzGlRfcTbYQn/gu
	 u6GSU+h1pOBL+LXya5NOkqvheM6Bwv+vhO0lxsgWtK2kc/4XG9U8KCaksAys7vcRcklC0
	 /SowZtw6v/uL0tJn7/gkMzWVSnfVzMEjCOskYiIvbNO7kxvQdwflSJypENbC3DnOzrvNF
	 lP24IdsNmuzx/oQ1p56eYwHrxS1/JENbJOxExXydzRxGuJtE6vCajcP8DRfFxuT91KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cIp74VGS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c8EFoeEy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 733FB606A329
	for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 15:28:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 733FB606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cIp74VGS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c8EFoeEy
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvnhM897828
	for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 15:28:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=HaOzPLMEqYH
	vTZobDI7OoVCm5jdgzqMLK+mRTD+JygY=; b=cIp74VGS/PNFdvXgqaX/7o5kHaF
	kaok1rV0hqE39W9Yt3BmelB6NT9lqm19xAtOuVBEl9t8xS2gNjkRxPZMWC6Qthud
	V/Hc3/aIDoJwJBY94IQGCHBsX11PZd2FWnxj4SIogcOHBiK1mjFcsXOPOS6TIg1B
	/4lv6uNXEk2/xvFLvbWNUWRXfQ+5jxWywDkhJEi6GcJVDF6gqLqCMkvc9GDWbi4Y
	7+9CRV0VJHYVgVDV9Gt9u0DmjyjlRC61NoYu8AJLa2f9W5AoR0Y1zVsbqjsfJhb8
	ZTtxvvJV0EnDaTUNlMd/IajeHsyS+lsm8GC0sUrbqCX8UjYabREVgWphNNw==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt91vfp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 15:28:19 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce139d76d1eso861212a12.0
        for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 07:28:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797002898; x=1797607698; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HaOzPLMEqYHvTZobDI7OoVCm5jdgzqMLK+mRTD+JygY=;
        b=c8EFoeEyg5SrWb/oY+PHsLmUS3Ymg6CihmXhAgyZYwerhrbtDFTQAFCUgt9w3s7SQr
         wBrc1Mpvq9VgT2CDpbsfrVaWPHrxxzMjRRnfog4E44qeS5C0Hey6dnEBJmdYBb05H6Y4
         WikpSVEAIkBtTEh8sfmHcsmL46ty1HCMeyY2HeaeTsGVed7+LZQdhUs7n3uoC+Upkdns
         Qn9f2P1eQaF5/o78dESmnTNCDGOJmmntfAE6k/Z6aflRAkwLPix1rc7KLXT78MIy6H+G
         3idLIigb+v8EuFzDA9tt6MqqWSOYfROCEe51yKBDwb1ATlHChVarbu3nJz/Ws2e37YLe
         ZUrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002898; x=1797607698;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HaOzPLMEqYHvTZobDI7OoVCm5jdgzqMLK+mRTD+JygY=;
        b=IDtGFe5BZgvo0CXsjzf0g9OR4E1pxkFWWJ93WnHyHGr1xtyETfPJCsjtm6Inil9THy
         uV6bpjHyDPxgNQJ67fR3QhHC69c2Of/ShBPOeWoRKu8f29wHmh8plQpWkMwY2FSoN5Wz
         QilZbQIyNPvPtSxJjSI3y+hc7ko03DBcDOAXtMYkIU9mHT92vfItI2u9r7QMgPu+ZZLt
         sYl3vS/IOJ8tNEV0cxfNyC/ETs/R20I48Bvr6Y+6gtPH+VekOCf6TwFyRBb/36sG4BOl
         3l0xgixaTlfppd8Mz53nq7oU1fyVuFTArm5wXbbNNC6lvj+yk6oQ8Eo0VsJahl53qXZw
         3Lrg==
X-Forwarded-Encrypted: i=1; AL+hErENzYD/EO+4JPtMqJ787tZ7a1pCy9jWDa1+LSjiGjxHua98O47LQfmzUh8GoDgCAto9bKdWgeohpNU6RQo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFH+TuCw8LX5V2lAcyWtUL7izE1wQG26npN8AbxFoJGQC/XGvxi
	i8YnwVloqGKkQUprpOrXQVw7sdUKikabzPT4P3nBvx14iiT9QwLE6jzHTdjLD4Y0LszwrNH6Vgn
	ZtwAY9XU2hLi2LsiS9mhX+7Qf2E2kV7995kXMnBDxrp5UAy2RK0vEmNkPK7AqS9EVPb8=
X-Gm-Gg: AZFdTZf1ULpRuLx7flVHHK1qVHzxDeoIKF7pQ27mHBhO9tGVipxZtXLnY7weDZ0Ub1T
	Sf7ggKNWImToqdNWvk+K9DnAgR9pdWP7W1bxq8Ap2DqtQgmmGVeGBcdcLWdAsvIQ7zqu9iieZK9
	i2I17DiTay8nj9zaBEXcwykpkA6TwRH0Hj2elTTfeuAablkKhieBFIZYmdtX5gw5Wb5Mgj5spP7
	ZrxkB+Hr7GhmPylJsv7XxUoa74/g9EdOchAAQcU3Pz9P9QV7lufPJxVsERwZaT/WtFtTF4l29bS
	SBEKodlqg0fRJ3xq9B5Lc9H45iZiW+WHL5sfPGPdypcxApndu8S56W6X5DKGdQfr3TQweC0xnjX
	5iBcUi8Tq//czCAN7D5/iB45nev9wdYbV9T2w/0FP1DboFtWzph5eeaQXL2k9scQBwmnYi0E52a
	HGFWnES5+UCZ1n4r6pR/0UQpV3//qAKfPqYBq5U8VOI/eCONkNLCeC28c=
X-Received: by 2002:a17:902:f790:b0:2ed:1df2:8b35 with SMTP id d9443c01a7336-2f47ba00939mr29005145ad.37.1797002898367;
        Fri, 11 Dec 2026 07:28:18 -0800 (PST)
X-Received: by 2002:a17:902:f790:b0:2ed:1df2:8b35 with SMTP id d9443c01a7336-2f47ba00939mr29004945ad.37.1797002897923;
        Fri, 11 Dec 2026 07:28:17 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d8d0ea4sm21326005ad.1.2026.12.11.07.28.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:28:17 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Vinod Koul <vkoul@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        devicetree@vger.kernel.org, Bartosz Golaszewski <brgl@kernel.org>
Subject: Re: [PATCH] dt-bindings: crypto: qcom,prng: Document Seca TRNG
Date: Fri, 11 Dec 2026 20:58:12 +0530
Message-ID: <20261211152812.1302297-1-yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <b13bc8fa6aac6e9164ce9ad0ab202d0df491331f.1795517666.git.yadu.mg@oss.qualcomm.com>
References: <b13bc8fa6aac6e9164ce9ad0ab202d0df491331f.1795517666.git.yadu.mg@oss.qualcomm.com>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfX2yVhGfM20ybz
 Y2BPEKewQF+WJGJS6tVJtCZodkvG6d7DhoxWod4Nm+uso3Xbc0wOgW8vFbW+ksCflacPsu8Dd8g
 0UGUDZqExxcwgJoDRPaBqeq34AU6NGQ=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1c1693 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=XaBKu9dhVShpGIRw0_YA:9 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-GUID: QYz4eNh0xQ3wbJ9RnVMbql3_ziuCjFuZ
X-Proofpoint-ORIG-GUID: QYz4eNh0xQ3wbJ9RnVMbql3_ziuCjFuZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfX50RF4Lv2XgPd
 sxBz5NsW9JGGtZlh0Zi/7pzmBulGjlGxVjrYTRjQ7JIocme1S7ls/iPHL0dKMobNfLx95nxIbHq
 PK26XGziVZ1ai8kjwLJmHJezArsQRbl18uEv8vKt3eNtKAh/PtRdF9NO9s3sUrlulbN296nqkIJ
 LVdfXHcTA40Qy+E282+amFfhfxcWOfvCn47E7i5Zxl7R4eyOUQfeuu7IY/cRBaNQEhVWB+pG523
 5bVgxmaCtcD45HY6pthhYwFXF46UA95FSTpqrRgzc1Jf6qzgM9d5pAVMex93qlTnbQKNB7j91Dy
 DA0AjTANmTDRYFLwSuG5Sl6KsEMkLcmRGBKXtWRm4pXpRapO1S8WatN01s26G4heD7qQNzG+GRU
 BDqk6T7nUV7ByAZuYOrDAzMmjLHwCk7E8QMqhfZTYNLDtpf/4D1tB+UcPVVPjaXCMMU4KwF+QEf
 p/Nh3e8R4oBGxjNpThw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110061

Superseded by v2, please drop this one:
https://lore.kernel.org/r/07d2545b5bb6bc292ea394e1683ab3c5b757fe94.1796214626.git.yadu.mg@oss.qualcomm.com

Yadu
