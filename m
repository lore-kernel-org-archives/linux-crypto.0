Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338150;
	b=3xWCvWzwprKazKu3TEbyTS0SIKAXkFvwvzV3KSl8wk6BsYFNfgkjBkdGEXF5Yhfy076h
	 Xb4yXycVSKBuSkN6sScwgjDEnhPCpGS1AATRBBvj3j0yyysBK/QgpS5WchfwyPHl6/NZp
	 J0UBkO5AC+ote77a+qxsW3qAef07hpVsVjnHrDXsMPJP/sOZApMe/tE4ccMWX5EApZW+P
	 oE7p4PuiLv4fjyi8LyLPJCWmJBEbewhU6x2Hee0V2H91iWmcc0iGQOK1T6qAf3zxcian2
	 XrH9MbjXWHnC34G4ASmV7ROck+xKkDoshyYFVbtqabddlX9aYob5H+QP7H9H78WrqhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338150;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=69l6DqigmS05FxVgit+kjl4kZe9qfeDJMhQ1Uj1GAKM=;
	b=1Q033KymNQgsPNiRTSrsMwvDmVVd44zf8HOaudRusATFdguk4pzhGE/iOc+vv/CQue/a
	 eRTeBv4ZxWaW0zXJvox63jYuJitBFN/8GQBq0sH4OZE2slRTJeHr6BmzooS0qTzaTN8pR
	 /6w+ohtV6RL2khbDmtlTDiKCnQgaqPeIoiuN6ciGmZh+HDqchikWFN/GwUstjMqatlDfV
	 eBvpfw2Oj6YD57XSDbr8UOeylxnfKMcodK2OjW0XAv5LxYcchak/UVAGWCNtsPa43D4Fy
	 g7biPX8MA6jC27DtGGOVxeOTkdE08VXsI8Dq2Ed+o7eSPxLZ7SirDa4Xkmhy4+QVpmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Be5rt1Ct;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AEzDVorB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FE64606A326
	for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 12:35:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FE64606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Be5rt1Ct;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AEzDVorB
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFA2X1H145010
	for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 12:35:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=69l6DqigmS05FxVgit+kjl4k
	Ze9qfeDJMhQ1Uj1GAKM=; b=Be5rt1CtA0GllWlsko9JePV8HkTrEJFutFRxb4Iv
	UUwxKC8K4eAtYL/9TkL7UzZUcngBdVQiodAg91AtnULqbVm6xRgJvX3+PTQGtNh8
	yg5xL5IoSF/9Mf5ZP5YbovRh00OZFhk4t1ql3Km2ISoxITLEl7Kka7jsfimtuI03
	teG+qcDMCeRrgiaTWrgSTLpcNthdIl260YLiAjjMVrOOFanzke8jfyVblwREo0S2
	kS6W5JkRTO7zZs7xrL63ZRHGdxD4xZ0Y93S+DmEVTMh8Qe1YKBdLUNlTdyQMRnof
	rSALzUr7118wUjsdLOHt/C7M33LVBDqK85EMk7l0AW/vlQ==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mhxbh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 12:35:49 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7db153cacb6so296736137.0
        for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 04:35:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797338148; x=1797942948; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=69l6DqigmS05FxVgit+kjl4kZe9qfeDJMhQ1Uj1GAKM=;
        b=AEzDVorBMF61E/DJGXo2fDu6rBg/4NwGR72O43wYyI2/0fheRqOWW6h/w0oq6lfQyB
         hAb5A23habomfLGjspeq7Bvay6r36qnw6XNE1cLvpNPpNdZzqsPzyGEtsrl4ZOFTwmzy
         mWJ8nEo2fTL/vD19istU3W1wqGnR5A+0c4IdUdDmD41jdexu0kmejjohPCe4UGY4fgyj
         kqqfOdg6I8qsmELl72kAR4KS4+xhS2ll9Yqfw6zS7o9vulVQ+wm+YyMcJociY34nFm+P
         IifTy4TxApHdjA7J27jeM8MVIVwOGT+kTR+xKn6En+r0G4kx+otQhWHWVT2xEld8CgVW
         7JCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797338148; x=1797942948;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=69l6DqigmS05FxVgit+kjl4kZe9qfeDJMhQ1Uj1GAKM=;
        b=EKq5tOYHUaTCgnKXVgWHPSIajugpUuqC6XLF87/n0YBqnx/06StRnNTTwXeUeY6DbC
         d6urFXcuWB2gwYrQlGmLO61QfvQjJF0vx9pGG3OJBom9hDldTseKM43DYu7npwX01w9O
         RhgOD5rsYoYFaHKJkdEGWqLddghbeywZS++I2z9qz80AcNjD9/crpGEEwPci5Du9dfbc
         XniDDVjRaQwcnEI3uQY/vZj0Hy3yN5s7P2wHzcMjwMQmpKAu+UK+wIdL7a+ZvfnsNVAC
         oS+R2OMYlkczVh2jZk5vaLP8NOJu4YKxWXNArjgzxWqcxtmEg8CrThDPckCjn08PLu4L
         olVA==
X-Forwarded-Encrypted: i=1; AL+hErHTH3pX0BYDzA6FCrbLqvxhPiqdZfuhOYVHgkFP62VskSvBm0020kiMiu1qCYU/GfWMEWRq7F0Xr6G45eE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZoBUWfY0lI5Y17iZa5H7pDC7DdUPHStgFj8Q0c2zWtwUe/TCV
	3UaqXUYftxdKz4DxG7/30Nk28hm1LgfTYqUwk0UaWUiSTtMjJNHTWzCPil7ty7TqklBfMORbNZJ
	4bz05Z5ZQFtsP5HC6UQQJ9KyaWRsnjyOZkODXiKqFUD/Oc2y6XBnqCYMwmWv+sTkJ/5E=
X-Gm-Gg: AZFdTZcnSmtSDezCN9dB/sscK43EoTphmiyu8arhlG8+t9Y4aTCtgdZ7ahRA8csNZeT
	6t3LTgV/tDp2B5hYy5rKMUMRuKm3pHi/ggH9j1EJW1hXyNRLV7rl/K1eiwfIpld9qpkAP7s/mcG
	KKGv2Kbg3YcHkglXi5yPaz7WUfCrlsuGBOWw9N9qpU5+EVaUqGV23qB6C5kJ4v0UK7CRwDA47Yr
	cPWEcU/IIYfTYQvuo0plODH5LB7Qg9jVjR/wcE5G3lV/e6q3ayoztzzHZ1F+DRpXSfcRMZndONQ
	cK1FjBEKwV3d53XrKBDxGfR9TWkyC6h9il7UQNYPwfP1Zb12AbmgQEHs37VpyjgryawDLztf6NN
	q6SYbLKKtwSg33JYcKVqTUs3upoRzVQpIDRcTOTP3HsX5/D/szhVh4BR9WUMJ0rugRr2FME/TYQ
	==
X-Received: by 2002:a05:6102:580e:b0:7cb:bc5e:7d9f with SMTP id ada2fe7eead31-7db8e184f43mr5104060137.11.1797338148209;
        Tue, 15 Dec 2026 04:35:48 -0800 (PST)
X-Received: by 2002:a05:6102:580e:b0:7cb:bc5e:7d9f with SMTP id ada2fe7eead31-7db8e184f43mr5104019137.11.1797338147577;
        Tue, 15 Dec 2026 04:35:47 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95f66ccb7sm4189165f8f.58.2026.12.15.04.35.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:35:46 -0800 (PST)
Date: Tue, 15 Dec 2026 14:35:44 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-crypto@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v5 08/10] soc: qcom: socinfo: Add SXR2250P SoC ID
Message-ID: <msearr3ly5nobukljigwyhpfkl4umx5fwkusj3gcfd47l3skx4@kr24gczyivrc>
References: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
 <20261210-halliday-dts-v5-8-43cdd5b695dd@gmail.com>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210-halliday-dts-v5-8-43cdd5b695dd@gmail.com>
X-Proofpoint-GUID: WbtMqxKVshhPvHvcKEXFmo3EheeyLqAT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX3mKf7ivz0VVY
 WNBdX/g6UNJvRjZ7JIsPrAb5HtI8NUVy96E/MxBKIlvOfRZ8XS7b5Hlg0pB8b088twNY3S4v3RH
 m2/k5q9Yj00R28TANfEnNwSPS/BcXpGlfbUvN4H4aTQg+ipalz5JIcYk2Ac4EgsyZdBERRDerl0
 Fx/tM4hB2P/LdAqSIivajhV2V8EWaC53l65+rh6SLknh+so1+lTG5jDIQ5snbFQZqNXJJKB28c9
 iwruYxVb2wi2RUPLSUnnHJnHsBlCRwkcJMesejZN5wM6o9Ltf7g1UIJAlpBKk5C90aoJX7Jen8d
 9iEQ85jW+YnTQ9AfJhJvXkwU6NIZcL4+8JF/luSoSiatmW3ZNrC75Z2RJOR80OZ4T60fv8SW8FU
 6of0oAM4+RIx7wC4tJGvvWMNqBXopS1bR/xtmXtnjauhdq91IQ0xogtWW7gROEQkcS+jTH5rGux
 vqAbeTMPNfMwG+BC9sA==
X-Proofpoint-ORIG-GUID: WbtMqxKVshhPvHvcKEXFmo3EheeyLqAT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX9RwgHk3xz4Av
 ZUQU/8asGv/gTzIcK7MMg7gpnszOFaRjdhL7YoNelIJJ6I1G2qIH9H+QBpvcNq9+4rOBTRbtSHu
 6SJhtd5VSBpcJ3go1RRD+8dL7clvWjQ=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b213425 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=LhRocqwud-vUSYytIowA:9 a=CjuIK1q_8ugA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150049

On 26-12-10 14:20:48, Stanislav Aleksandrov wrote:
> Add the SoC ID for the Qualcomm SXR2250P (Snapdragon XR2+ Gen 2).
> 
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
