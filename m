Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977078;
	b=UBzOEFIOc319UHUl4PiNjHkOvK4NVbwNofRJKzIxZ1CTsD39aabdgmmbQHE0dfRFHWWn
	 vry/t+KBltjsLRhJdbLnpChr93tivymWcfXETYdjklB/hM1DHlzEsPP2YfkLopzrJh2ts
	 1k7nO5wc3evdmwdqHl9ahsDo2KBt70gCd7klVopwT5kDrMwkMua8sOaSJIwo9YJSuGznb
	 BLD/V5Fkv5zPbgzZdDcyaWGDisSgfMGSlKHnybom+E9wrALF4NMEPf5PmyWeDssRquG5k
	 YlBFz2SG4NpO3SBXLjITOfP/Aw2AlkkdxVtDkLZongZr0kqRjCNgiuIa1MinMwneuDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977078;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NkDHvt+wDVg9TPrY5g/6DQguVLzJ9Kc/Z53P+BlKSsg=;
	b=SCU9T3u3ZV1/508Z/bcS9JAtkzv/5wOyv+JaTKCO/WK38/gkfptigp5RkI7Rin5wxJK/
	 nmWq8LUfg76265yrPdWPey74AvNJ5pDyddGfQCx7JGAX8vgffu5HmNUYBeeHUb1p5/KIG
	 U6jdFV7eRxpzXnaOBFQvXclQBbTp5sq6UbP6bmmMrcwZd0+ogDmUkMhp9Vdv8mN9YvSEN
	 lScQ51LUqljJLF+OIhB6Ap5oTkv7ym6CjTayNTmTdeVd8KnfvQJ29VM3rPxyrIjzzCtxi
	 E6RsregYXcC7lZm5haz5HT0ENhRaMmKn2y7X8UNmeJD06H8lvkVDgM2UTr9A1UKNqDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PteR0dMh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bILSYGMs;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FFCE606A31D
	for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 08:17:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FFCE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PteR0dMh;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bILSYGMs
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4uZhn2975771
	for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 08:17:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NkDHvt+wDVg9TPrY5g/6DQguVLzJ9Kc/Z53P+BlKSsg=; b=PteR0dMh2Or3QoKk
	qG3sXefk08uBCVuOeTGj2gX2TpiPSvC/TzUpc4d0UYxyCC2mpAT03RTgH3SYMcMs
	HANyUrqraAxBii7NmblvAw+sJCrMn/Bsxhzz1bkMoKNKz0Zy5QTSSmO2G7S7as0k
	GYSX3f2SiyErTFPs8uT17ioO+NnDGVkOEmUkicive6IRC1dIALDQf7uz904WH+Vb
	jFVTO5wAgbmbJo66rDh0YCu7M7GZ3laHgO4owUJymsEpLN4YWgMe3mL9bdNkgfbS
	aB6jisdNOyAYQOBZlmSoP3vg5CliZL0Gs4jV3gef1jTG2jtSy/YqD8eqqt2wmt7G
	Ng+0Kg==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hdadce-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 08:17:56 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8b930598cf0so1426141b3a.1
        for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 00:17:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796977075; x=1797581875; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NkDHvt+wDVg9TPrY5g/6DQguVLzJ9Kc/Z53P+BlKSsg=;
        b=bILSYGMse+dDQjoJOfzG6OQMwZsel0Oo1F7b1XNznuGAb2BKN1cbXz07iH+/XhFsPO
         0dqaqWL1fdWRz0vWJj7Ywr3Ct8OQ0hahbuehstNNgs/G0TYm1I1pFLnl6sL6mgoRsmMc
         dqMCppAN4LuSKhSWaLJ1qasTEPItA0FUIYAhYLCZTSD5QRO1A3VIxUOhFPkKGqMiFOK4
         Y+ZBEUvIIcVfmcCaA1hZcarEfpn/M8y5DPk2Xk+gR887K5f+Ame6u1bP1jC7xCdrUqKI
         bmreP8NsplWVUSQEHUr/YXGnhEE4Hc+O/L4+9Uw9n7OgAbVJSDHDOy8lf5vaSLdEXCp/
         vAsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796977075; x=1797581875;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NkDHvt+wDVg9TPrY5g/6DQguVLzJ9Kc/Z53P+BlKSsg=;
        b=iqq2F1jUQUK3In26XAW5zN+FVXCYzNmzyGlydeiyXdHbRdtMPPMzdWfOUBXCij0Szi
         wSy+UGs1rJRo+yn40/gyJG8pBSYY61T9kTf90j08cas96BSYl7rwFj6U1BzsRfry1Luk
         arxpAaibEyA2s4V8DLTAr2LHbgfEuwBrpMnKmpQj/XKePXxChTFKoXQeo6kdVUKIzuej
         cIDz4U5vJ0myL6i1OlPa0DBclSj6vS5LAfNQKRdfaXkouNhenCviGk+/AgX/ZIf60JeK
         F8VlbJzhyMf07aRkzGbhCmJ+0Eb4+pWxQaSPSVNKuGmrRp+bpbb2B/nAoeWP6AD0erC3
         q01A==
X-Forwarded-Encrypted: i=1; AL+hErGsd4+rF5zP9P/cRDPIHJQs/tf0v7DMgutx7kLKJzM4u3xkNkdnWtojYBwLRSIKPLzi4vomjdop8ZJJtdg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEv7qTOELVTVgdBeuLv15Nk++h3UIdO3rmTK6aWv8w87Z8aDoe+
	/PvES4PQPtniguc9W57MYPiKTQs0hHrDht5DQ+kCs/qZXN9Xx6eYltv6h3spz8fId8FuV6nqHif
	JwC6G/vlzD5yG4BCP+qkCr49FaWc8l94SEpIxhcCUCqVgCeUodxEcRYAfTiOGvj6bcWs=
X-Gm-Gg: AZFdTZeuJYOQnPMiH8NtyLbbdrR9mab/NKlx1flLqTNgouo6i91Y4D9T7lwHYDrlHSx
	SW+94G31WRQCV4WyrTotuAcan5EMcSA4iKVIgDGrMWp7ZshIlKSdM5gG+5PDuEvPDxPJSvV/DmD
	QEozfYXW2UlBPwdMk8ejsuo8SrYxmmLTVcUcaYfewVnU5Ae3iz+GfDtgORPiLdgS5ViwOD+m+Pt
	KmfrYsVgSWm+3Lb1sX/YbAl7il3f9+rINiwUwzk1S/doorKw7bJlFStSfaQyqsj5TwZFbTMB0dw
	CiOSj1Xvb0q83gyceypLuiXdDjvgg9KjWHtPLxy8g2svkKGSLl6/VDWOlj2P0R0Et2pImyT8Oed
	gPEMHyDrfnNq022HqTdHIjAa8BVo5ZHV3MnE77jbFV6iQxETWvMqvPrXuaA+iyL2+EVhnxxs7Xi
	cmMH8rbbKIMuh25X4Ch8xI+LK+OJzjohK67mbKZRxnp0G/lBrdOYJ9BO83BWuQI6Ws6A==
X-Received: by 2002:a05:6a00:1daa:b0:8e2:5976:3e47 with SMTP id d2e1a72fcca58-8e7c78c7daamr1933756b3a.11.1796977075453;
        Fri, 11 Dec 2026 00:17:55 -0800 (PST)
X-Received: by 2002:a05:6a00:1daa:b0:8e2:5976:3e47 with SMTP id d2e1a72fcca58-8e7c78c7daamr1933734b3a.11.1796977074978;
        Fri, 11 Dec 2026 00:17:54 -0800 (PST)
Received: from [10.79.116.36] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e87b551becsm556339b3a.48.2026.12.11.00.17.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 00:17:54 -0800 (PST)
Message-ID: <0daae75a-d662-4d9d-8c04-9e16044b859c@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 13:47:49 +0530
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
Subject: Re: [PATCH] dt-bindings: crypto: qcom-qce: document the Seca crypto
 engine
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261209-seca-qce-v1-1-54d51b39df7c@oss.qualcomm.com>
Content-Language: en-US
From: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
In-Reply-To: <20261209-seca-qce-v1-1-54d51b39df7c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: pwjX2LIw9EunXNKDscEhFZgnJ2tYxmZP
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1bb1b4 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=YieGK-6WMtHxuM8UpQkA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-ORIG-GUID: pwjX2LIw9EunXNKDscEhFZgnJ2tYxmZP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzMiBTYWx0ZWRfX2hmvBx3t6Kp7
 uoYHaz4N27DD5ERqosJoKayVXB0s6aohu2FqWOGKtrijbiliqPxrjxs8g9SHMoI8l8SCsdT33+U
 X/3hcwFo7D8j/dkJZdtbKn4SUBLCq4RIk+k0gPIpMbka+aAQRE9LztqcrXcLqwH8tq4AG2dqYjf
 NSPTKuaH3rLOC4meigOSTSK1N0rbKem4evAP6GOJbE3LWyePA2Fx/E+WnSyEDszkk0RmOOe5Gja
 XAxFwuVzc31f4SoOBY+Z77tT3H9nMQx6BhAXYMgaolu/TGQHVVbqkNDkEY1w8kzwbLVrXvkAweh
 PuE97zeJYLCy7cu5VqcP+PXfd8Jq27/YEzmJ7yL+h8cm3VxT6deC4TQ4fullHfhpVQ6GVCvYapN
 tP0AYxxa8bmASekCAlwV2B++6mKM3HckMNkPGQ+pZNrJMh4Xit2tPWHpUVaNpWVlbsBIZohjV1Z
 BKbJTq5aObrz2aJZfgA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzMiBTYWx0ZWRfX7zHC2b0iCJwi
 B1iPXGAtReJzt2L1DRrHx2SH60h5gIhoEVjtzMU5xOixmlZb2DlRR6t0bu6GdwV5TLl5Xmgx6DL
 WvDYA0OQ7weLT1ScVSi8gs1VymxgvbE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1011
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110032

On 12/9/2026 10:15 PM, Bartosz Golaszewski wrote:
> Document the crypto engine on the Qualcomm Seca platform.
> 
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/crypto/qcom-qce.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/Documentation/devicetree/bindings/crypto/qcom-qce.yaml b/Documentation/devicetree/bindings/crypto/qcom-qce.yaml
> index 5a653757ee752b004d1c9778e512b74ece469f36..f0aa9612895a02c98da5bcac1faa97ca5aa389e7 100644
> --- a/Documentation/devicetree/bindings/crypto/qcom-qce.yaml
> +++ b/Documentation/devicetree/bindings/crypto/qcom-qce.yaml
> @@ -54,6 +54,7 @@ properties:
>                - qcom,qcs8300-qce
>                - qcom,sa8775p-qce
>                - qcom,sc7280-qce
> +              - qcom,seca-qce
>                - qcom,shikra-qce
>                - qcom,sm6350-qce
>                - qcom,sm8250-qce
> 
> ---
> base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
> change-id: 20261209-seca-qce-40fa9a482078
> 
> Best regards,

Reviewed-by: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
