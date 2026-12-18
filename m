Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599824;
	b=ez3fMAUEmt1G41zUgbD0Bx/ruxIE5LWdhrzqBY8AmwFLOFKJ1lVeFrvEjkmYmybnRAar
	 cANLSW83odRl+9NNyNSQapq2te38lNqAAOpsQyaxEBpW7VvW8Pz1XKxZ+CQTXZAKtqlRa
	 RyMSnZsri7Jy/vRO7ASrrqmurDVCk59LoMqk/Xg56OoOYhLmHGS0U7NKV4tiJu9rzg5QI
	 V9sFLWthVIEbUHH5qRwCLUdwVJOt59WdUQd04MmRtsiOuXQGn1znTvyjub6Rg9Xssfk29
	 Kr4ov96gFRPkK1OjxYF5VWMN/UvF8daGvLkdRNHjeNEfGar2ZWChbJKks7jQI7PKe2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599824;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bycG7Tj7suBvZp1gso/Ccxx6IK7jH7vZHuOhkIyxQqk=;
	b=KMn2qHCHUwxeCw9fVnzMuJUUJ2k/z3LzKAT+OPTzdXEwWpx261mdvnzfBdUr2jBNhjjT
	 0aZCe9S6LiuyCnYgCeusA/n/yM9w+8cwlUOsz4ZRO04noi+uNsq4/svAGyK4e3kLzkLFK
	 EisNhruHtQt59IrSUMbPPDstNLeKXWXC7XciyCkFZxlMLnLdUPzazFVNh/IInsRbqDjnf
	 HOFil83kkk/OcLOZ7HRGfWcydaML18LRkgq0pph9+2LD1TL0J5DoyKETTBm4TwhVw/0Tb
	 UaJJweCLlDL0yQXP1aK3mbdbKX1Qx8+MPAq0/7in+4mIoNoT7tvyuSqR0NfaUBuXzfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DW2E7Ufj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ds1PeqzX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4D28606A331
	for <linux-crypto@vger.kernel.org>; Fri, 18 Dec 2026 13:17:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4D28606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DW2E7Ufj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ds1PeqzX
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBg5nZ2620387
	for <linux-crypto@vger.kernel.org>; Fri, 18 Dec 2026 13:17:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bycG7Tj7suBvZp1gso/Ccxx6IK7jH7vZHuOhkIyxQqk=; b=DW2E7UfjW5Las4I/
	HTCUkvFr576TXAXD1cQ1bpwwg6uC4inM3wkrScM3fhofJscM9DU1wFFn2rwuv11h
	rs1v04pQBstgDAzHXU9mEvx6VFGO6sw8zc8FcAdIjnqjkW6/kEnpr84HTnLLTpL6
	7+V049q8DafDCvXkD4vOLFDMTQNKXGkNjcTPBeDwKPNmhmR6V3FqxihgxjS4bNMo
	KMWwsTCQkuzDG7R/zwJtJYvVCWW/8qviKUBuSoCKlPWmCykPPBpDoIf1EJZxgCuz
	ds2KpYAWa2lj5z3DzqP1TWiOBucgKn9glavMDAbBkiLWigU/f3/Dg2D3L3p7jq7v
	uOqV8Q==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7abuey-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Fri, 18 Dec 2026 13:17:02 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5c9e0f047a6so133904e0c.3
        for <linux-crypto@vger.kernel.org>; Fri, 18 Dec 2026 05:17:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797599822; x=1798204622; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bycG7Tj7suBvZp1gso/Ccxx6IK7jH7vZHuOhkIyxQqk=;
        b=ds1PeqzXNzoc7B7K99T3+wSE4W7OoIIebUjLh49kKUAcH5BX/DiVHXhAu3nPkV/MIA
         l/nj9wDr5FzkFRNxVibL3FP0Yr4JlViNCMKDZPwsV2Me2IsDFslcsQMeYVxLkOxEtTCM
         VLwflfs+0V1+qblxHEeBlM83lMxKc1+t+rZ/YbXaUYh4oBFljIsI48y3PEExVEIGX+1Q
         NY/bF2BPC7xVjakfGSa71gb5wnKDAaGIeWPQWnc9BHusHjyjl2Z82bfoQ9ET0sRrNtpW
         OWbtkOWBecgznMkSZXd7jq3Y9Funxq5Yowd4TE7kQqmN1LqhBDsPyeTxiuS/NccJDiPk
         boUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797599822; x=1798204622;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bycG7Tj7suBvZp1gso/Ccxx6IK7jH7vZHuOhkIyxQqk=;
        b=u2XTICo6Q6Zxc44UXt0F6QVDAk6Q5YdWuHU3Je49BfDpc6kgNA1J7+1L1acB/3GSQX
         iI5hQlhBgYzWc7Cc1ULqdWvQtW9m/Z2o79h9tbVrRq/3RrbYsEsNqXWc6dJt04vgpueT
         XAg4uOqiwV2iXVM/yrhWOmudLMAOr6BR0uh0EBik0JL82IoHzvsXUnMzFe5d/WpwLt85
         51aTJ+qTv+ZdwvfmxHcZ2eOYjy0x6Y6RlX2Ik7uGW6mAhHMOMBeyUYXruh3zORDTagvU
         QdaRtzf7V0PhG8tjsEyJpbkM1/t4xB1/ny9Kw6SzTrd0hDEBe7fVfJho9r6ygf7keKbx
         G9mA==
X-Forwarded-Encrypted: i=1; AL+hErGXZHCkUQnKak9SHBle1PnkN/ZABwGDqCd8OJeeqTLze00EcH0wY0FD3pcZxqUOg8NeIuNdjo5PuJclZ80=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2RvVx1b8eKsvsSgByGW+IzsunlulScV7kDZBmOmbJe9Xq2aRH
	17biuwO8hchhB3Iq558paIoFG2HXcu5abjgIyRuoxuyLopX8a6ztCdxzwHjKd/EQtVuX0XENyc/
	yUXdra9/MDIPaiAU5WZJmB9l+pyjhHUu/JqD8Nc6lspp/uSXXLpKv2GwfihR2b8vUdYA=
X-Gm-Gg: AZFdTZdem6ViPmVfq/H4mFxytP1iCn+q3IAUPhQejE7+PW4fX501MIRSl3IlmSmY/fL
	iZMFt3TrepZnPAbuIkeFzwVofpyyOYrisggBeAuXYzhxh/0Q8R22G7/DYz7tNnSKCkJ/+aCJARK
	VR7nkHCGtyxCOcXp4UV2Hz+0/0f1yv3UiJj4mGNr9p8obv24XOQNxnAoFyd6/tDg3t9HMY5j28N
	Z2BT4lZrBwro2nvRBNRevf33nAeKaToB6SWN8N78RAC5B2CW++a2Rle4GYWJRpolHc0TfPXQMfX
	xsbCJbdzoeE9lUyafV+jufsYqBo4NIv3PTbay/EafAVtFHo7iDJLtJTCitAmDg/o7dMXlItn03Y
	6DRuexXfTRUj9IBLml7/SuRZCWkPKRz5Ge71KnlySCTKH3HEpz7Qqj2iUEImIMejrdJqlu3LCzW
	jpTjdU+g==
X-Received: by 2002:a05:6122:e01a:20b0:5f1:cb96:9a1c with SMTP id 71dfb90a1353d-5f1cb969cd2mr632992e0c.2.1797599822044;
        Fri, 18 Dec 2026 05:17:02 -0800 (PST)
X-Received: by 2002:a05:6122:e01a:20b0:5f1:cb96:9a1c with SMTP id 71dfb90a1353d-5f1cb969cd2mr632942e0c.2.1797599821507;
        Fri, 18 Dec 2026 05:17:01 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ecefe1sm262393666b.54.2026.12.18.05.16.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 05:17:00 -0800 (PST)
Message-ID: <abb0f816-c827-4734-92d6-40fe7b28558b@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 14:16:56 +0100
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
Subject: Re: [PATCH v3 22/23] arm64: dts: qcom: Add initial Camano dtsi
To: Aditya Choudhury <mail@inferno0230.in>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Jassi Brar <jassisinghbrar@gmail.com>,
        Srinivas Kandagatla
 <srini@kernel.org>,
        Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>,
        Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Wesley Cheng <quic_wcheng@quicinc.com>, Frank Li <Frank.Li@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Krzysztof Kozlowski
 <krzk@kernel.org>,
        Georgi Djakov <djakov@kernel.org>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        linux-pm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-usb@vger.kernel.org, dmaengine@vger.kernel.org,
        linux-mmc@vger.kernel.org
References: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
 <20261218-sm7550-soc-id-v1-v3-22-33971f121835@inferno0230.in>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-sm7550-soc-id-v1-v3-22-33971f121835@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b25324e cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=qMWoSTNsDcoQiBdHuD8A:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfXxtQNPqf0IEXD
 Q0TBUbcAUxdubApgMl3DfyqaIPffvW+S5DQLAHpwLQ5TemjUuzdNtRrhyZ8uMWjvHsr+ng92j6N
 ghstnfOhec8N0Q/a3KOFWahBE9tn0Kc=
X-Proofpoint-GUID: dKe5y5RcIM_bt-rr-rSjgsYhyq64hCpg
X-Proofpoint-ORIG-GUID: dKe5y5RcIM_bt-rr-rSjgsYhyq64hCpg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfX6vhcfbW+r2YT
 eoM4Jlz6R6eBXjg1w9UM5bgMxjuBhGA0D1Pf7zC1yAaIIOrLC+9Hr2NBfLFqSf+ku3N6/FjqP/D
 QtHRpqeR6GGMeZh7O10+4prBTcVfpp46V0iGk1BywHOmgpPeC2lj/SqQMLscUDsm8D6JlP0fwBK
 7ag+CUVWQt3/3044R3B+FlC83EIqlQ35p27cUsC4rDQcBMBYuuGyT3IPU7Xs4bcoCB6GtK6nTZt
 vDP4xROIbNJbDNv6gmLl/jgIyEQiiNZMq7GkkU2pnZT8O0nNhcPEPyuTXjE45xfKsqG+ZHljZ8i
 Nyhp90VJ1Ntxp9lZGTA7qmbUhK2/HiXvKuxifaVvM4KvcCInFf9LWKFk/QpxxpEkyRmSlTC71Bb
 fcAhzdoYFBvUpabX4ERhLVcegciWVm86mRoP5uR87dRK3/YQW2JLsLAct6M0v8XfpNKw94S06sm
 RmDDwfZe9xlW4q/kXNw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180052

On 12/18/26 1:25 PM, Aditya Choudhury wrote:
> Add a devicetree description for the Camano SoC.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---

[...]

> +		tsens0: thermal-sensor@c271000 {
> +			compatible = "qcom,camano-tsens", "qcom,tsens-v2";
> +			reg = <0 0x0c271000 0 0x1000>,
> +			      <0 0x0c222000 0 0x1000>;
> +			interrupts = <GIC_SPI 506 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 640 IRQ_TYPE_LEVEL_HIGH 0>;

Sashiko suggests we should wire these up to the wakeup-capable
PDC interrupts: 26 for tsens0 uplow and 27 for tsens1 uplow

> +			interrupt-names = "uplow", "critical";
> +			#thermal-sensor-cells = <1>;
> +			#qcom,sensors = <16>;
> +		};
> +
> +		tsens1: thermal-sensor@c272000 {
> +			compatible = "qcom,camano-tsens", "qcom,tsens-v2";
> +			reg = <0 0x0c272000 0 0x1000>,
> +			      <0 0x0c223000 0 0x1000>;

Please use '0x0' instead of '0' for reg

With that:

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
