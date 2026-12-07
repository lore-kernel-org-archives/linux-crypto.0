Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646050;
	b=a7vsxo9gqwiqanV8pFiNhw09JOhnMTJcfdEE4cCOw83RKl85MYB4eK7GqHtr6cDGnirL
	 kipaqNq4WKufgDTshU4FLgZuVbQZ3NPsrmB3GU85kfg/+rNhyaSitwDfsGYCkOnDVjNbx
	 PaKMJMV3G+wF1btV9s70x0t/Fl6clYPW9ntU2q6CV0hPJvSPdfq+IJ0U8+tcPsTCGqVVX
	 7WXrkkvOLEEyqq1ttq7WoDOeNm8y746nw+wHd/TAWoaacZJkRwWaArDpoNCvEeHK6SXgS
	 vuf5z36SsZe9/gXZguiO6U8OoTiSOrW/9niI18WYYGsjzD4L/ajDA/D+LE+YH31klsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646050;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vWG1JGguXTVS+CalkZsiJS7A6KbxTLgzcpDU4rNQw5o=;
	b=MXZXiwxWIHSNBdycK560sCIu6PV2CZlennwC3X4PEV/SgVNxPC+Yrb5X2k0+VQHUmcxi
	 YLykUv9Gw8JwYjD5d7GdUVfGAxhnDIOAXRiYV6nGlx/I7pnGJYmEPYYV9PB3rG4IN2XBB
	 UrtLmyNVd46LnyneM1bOp4nP8LrxsZorxrpaQKzmNhlBqJ8ytUfd9hFy82irM83F0ZSDX
	 AYcYwGu+akDDyF4/6Q5dK7dE42XXSinzsDCRudcPYevdQKsc5q7mumAIOx8gffumZ7StZ
	 ZpBgdtKlKydKckksdqpG8oP9ggTFvI1pvCP67b5cYYwifKNeE+S2Hp6l03+4IJ+PHpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iZvLvLNq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jxr1v3zz;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B7A1606A31F
	for <linux-crypto@vger.kernel.org>; Mon,  7 Dec 2026 12:20:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B7A1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iZvLvLNq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jxr1v3zz
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7B7o8J3530078
	for <linux-crypto@vger.kernel.org>; Mon, 7 Dec 2026 12:20:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vWG1JGguXTVS+CalkZsiJS7A6KbxTLgzcpDU4rNQw5o=; b=iZvLvLNqweKKGMAc
	fEsTMt+Ru8uj/3Mn3WlbApKUWpDp1wu/kjfW2HhsIS1+gH5TyI8ETCM4gn0v9zh5
	V23iwd1rP06btRv3fvGy/OW1m3Gw3zmLemjpR28DOuRLwuMEorkwzyVsd5BBNbDQ
	mlYC3AuZJx2bLVvlLvPZuJvvyJhOrY0rU+yBIsOTtRrl1/ZVNyZ4GY9pt3YSJwpp
	Ig2pLxH3cCG40b4XAJpCRIESZE4nIvtrPR+Kq9ptW8XJm15I+1zXeEMPAtkwP6eQ
	mltBpS4NReze0GJyuobBmHaAH8nUKMfrYU65lYdOHaeE0LvcGibyLZnSg5pGcGlX
	Bm9bRQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdunh08jq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Mon, 07 Dec 2026 12:20:48 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55c4997063aso6371161cf.2
        for <linux-crypto@vger.kernel.org>; Mon, 07 Dec 2026 04:20:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796646047; x=1797250847; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vWG1JGguXTVS+CalkZsiJS7A6KbxTLgzcpDU4rNQw5o=;
        b=Jxr1v3zzmWbTxiL2wogs16etzMw0N1Ns2vVe7z0JEMW2qxdqeSs9bApnwguF9RfD5L
         cSo9z1BwoUn8ObtuMpYS4hnOH1ccfrXhYHyn9co3gOCYmMGKyKyvvXho879QzKLLe8EY
         oGCflDS8X9TOb6pAOLG0oU6SqeHEr01gMKesxHbWjFkDiMLYDya2G2hrF29ahGAOpPR2
         Op0e6UIHEALYSYCJuLq34TFk+7nEAy5fnKIV7rrSBl3qJrlPZnZ7dOzhIg7mQTH5dXy2
         ww4ypXdrQGkq4WNwY6v3M9icGQUnCPNWQrFro5tNjj7Ny1oeHQRK+d5QLMB4JGH7bFHY
         f1cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796646047; x=1797250847;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vWG1JGguXTVS+CalkZsiJS7A6KbxTLgzcpDU4rNQw5o=;
        b=MMOKAcUWM0xRiZP07lXiiH3+8XRDDWCurF98u3XIaVlGDSU3fV0c28pY+8MA5z7fPc
         3fBZclTn1A8kGFqnpNAQUck7bZ4CRJ6XBM9EAdbb6rQJUxgwFYBEkUJkOMbIVEks5akB
         I8fEzJuoM+hweS7D1ATRDF+pNIQ7bepVjp9kTZ2ztKyJ5qQi42rUz9vLrNa+YkAIePdn
         j9qt3XlGSiww5NhFwRszC2xWWuls7/kycTb6BQtRQOElYTWai0zrPp2NzqnrAzv+qJWQ
         UWqhk19em3lIU+skC+H9bmOqygryblJeT/elXvT9tg/z4l60szubC5e0yVlA8/NJmCY+
         Rl3A==
X-Forwarded-Encrypted: i=1; AL+hErGO+oVG5ftkj4wC1IPaqvFPYqdm2+56ohc5qNBDzV1EzmvYJ73V3TLVK7/cqLWJTcxq45/g1XddzSHf38A=@vger.kernel.org
X-Gm-Message-State: APuU4Z9MG5ecdj0ygyKIzOBU6OXm7Pzdn1Wt/RJw5/BoiIgeptmAHVRD
	Bgv9OxJqJXYjbWcZEMAV0Pjkaez3a20ScUBK8fHiao5xW1xX7DTJoB5pYnx2gLPEdHZnhRm8lRT
	qJkI7YXR3mfUQN78nWf1eBXJJLQHuoD97+Uy6ZgYZvIIh6HNACakOyQtZFGFloRAq4mw=
X-Gm-Gg: AZFdTZdw6rZ0FnCQOJFIfM78LrK+B7PkcmlkaslCr5pH8SO8t4juJ6UlqgNxF3MZVm4
	uAI8cIgp6gbk/DEKMfQsgewDRvm6YtP/RNhHsnk1m/DQYTq8f30Xgx/gQLWuScxbBszGhXGpr+7
	688oqQ4ummZusqa/7oTEvUUDMTbxMjNaPPQTLmdVHDP2LaLd5TTpzpAlmwxN49y9X5SRySEtLQi
	aN/3hhcRvfJDONpnMOJCakIJQdJf0/mblgdeTo35I67VeuuPuX6DcLGWpr20Y7PVAbbnigZF5H3
	eD2tHXurx+Uxki7zNBgXshT3gUL+jV7GwqtqzAdPrb0cJL9nlJCqkLtvmSQBf2Ip68hA0bHC9xn
	c+myrqN74e1C79hIuEvTOIjuAmjz4Gte7CUUvN7Df5F7Dv6GfPCFw1t9oHiO1SVYlbT7TIQ==
X-Received: by 2002:ac8:491a:0:b0:55d:3798:5ff3 with SMTP id d75a77b69052e-55e464c46a9mr130775601cf.5.1796646047336;
        Mon, 07 Dec 2026 04:20:47 -0800 (PST)
X-Received: by 2002:ac8:491a:0:b0:55d:3798:5ff3 with SMTP id d75a77b69052e-55e464c46a9mr130774681cf.5.1796646046416;
        Mon, 07 Dec 2026 04:20:46 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3eb9ebsm416040566b.47.2026.12.07.04.20.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:20:45 -0800 (PST)
Message-ID: <265f0bcc-a19f-49f9-b60a-3b6f024122ae@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:20:42 +0100
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 2/6] soc: qcom: ice: Wait for HWKM BIST to complete
To: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Harshal Dev <harshal.dev@oss.qualcomm.com>,
        Eric Biggers <ebiggers@google.com>, Ulf Hansson <ulfh@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        "Martin K. Petersen"
 <mkp@kernel.org>,
        Gaurav Kashyap <quic_gaurkash@quicinc.com>,
        Adrian Hunter <adrian.hunter@intel.com>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>
Cc: linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-mmc@vger.kernel.org, linux-scsi@vger.kernel.org
References: <20261203-qcom_ice_pm_enable-v3-0-86f79ce468b5@oss.qualcomm.com>
 <20261203-qcom_ice_pm_enable-v3-2-86f79ce468b5@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261203-qcom_ice_pm_enable-v3-2-86f79ce468b5@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: goizuWyAw5Rmn_aHlPIhqV2a735GcU1n
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzOSBTYWx0ZWRfX+p5eVNJuFmfx
 PN6MqAnvo2VZoAlV2UIAuvruqh0cglZYwmxgxQ3KnXUeygAImPLBarZbf9qGjFkrLlbmMGIDBuN
 r/CDXc84VEqQQaTc87kAU5y9GzPnCYY=
X-Authority-Analysis: v=2.4 cv=QeTzLcbv c=1 sm=1 tr=0 ts=6b16a4a0 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=Vcw7zEPMarRU63MKoFAA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzOSBTYWx0ZWRfX6tCwUqA7qaEJ
 WMAv0Vpgf1BfgQHyNWt4AqpbgZXF3vL7fZeWwlV46MTPu21jXop6U11LPtQnq8G88UlEqk3QkvH
 QKOtxvbPhpzT+7oqHOPv3jbNw+SNb0ib+OfJJTcrZJNiBVmvvcx2JMiCslftVqD3sFUxOEW2TTj
 kCFB6//lj9QFGQN+gkkA9TKe9pxQ+4n2gZ/2uw/3MU4XZsaoYJ/yxAqwjxD9M4XnZUw000YvERt
 dTb4sGTnui5QopBvNrisuiOlzDGHBgz+60f2aXHOfI3tVCW1AJDP6EwinfT4NPYGMO4VUc6Z0Xy
 DtV1MTLmNlUwL46rZLWO+tJILSzU+rbI5CPxKLCdZD+pcVhMkXZ77CNmUlMUMbsW7e3Dc8cCq9+
 CFgBcdpyyj6fPJ+kldQBEz1/8XFBIjOogHZN4ACb16Ye6qAj6GGW5T/I+ucB7CKbiu5TE7WXqL6
 6KS87Sfkg4JCfe3AC8A==
X-Proofpoint-ORIG-GUID: goizuWyAw5Rmn_aHlPIhqV2a735GcU1n
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 priorityscore=1501 impostorscore=0 phishscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070039

On 12/3/26 1:22 PM, Kuldeep Singh wrote:
> qcom_ice_wait_bist_status() waits for the ICE BIST to complete, but
> checks the HWKM BIST status only once. The HWKM BIST may still be in
> progress at that point, causing a spurious "HWKM self-test error"
> message.
> 
> Use readl_poll_timeout() to wait for the expected HWKM completion status
> before reporting a self-test error.
> 
> Fixes: 7cc6e0c34b21 ("scsi: soc: qcom: ice: Add HWKM support to the ICE driver")
> Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
