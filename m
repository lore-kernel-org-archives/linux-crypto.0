Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331633;
	b=YpXpt16ucFLrX+nL2GzolSQuFSoKb6PrnptP0Y9N1/mSUxGOQdPDJyBwQ3r7EwHqXkhW
	 SXuqudWdvojVZC+on6DhnBx9CiIAbBKMS70p8lnZ76zQPnzGFk7aXGOKQ4R0/nEYsHVd6
	 U8ycWzSjaUMKRz5fILncmeBXwHTFR0P+8uE8FTMjvrkWlrgdZlmXN597Vd09NBw/6If0u
	 3HOhOmyRq5ec+RiXABmJqUFb0p1RXI0jmqgC2rH7eptYr5e/yn9uxUG7lPtfi8i01JQix
	 qkXKqVuBx7d83r6hSk3cSOa+/3f5DbXCWV/udzq6TfroLUMwr89nja9eQu6I2HbSeOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331633;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:Content-Language:To:Cc:
	 References:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=5BNdcRub+dlM0I04/EE4Mcfw1W//n+ZMg+R6TTc1L6A=;
	b=xNtjf09hOy6gnGBFMAXC3Iu4ZZAiALXSt6phxUGOkf27ka9Ut9cCXYXz4MyKhaQFPhaU
	 Q+XL1xDsdns6GmgxUdmbCbjQVPt5syZl6Ya9OUqRt4r8aGz2mrdig0E6NMYHGzkQvTy8R
	 diA8mPm5uXrBHaJeRl+l7jX2mNb1/Trz23Eehey70eLgP3NIZh9WBZzMO7jmRpuo+meSP
	 ApnkExiPwgLamhNmS98IU8pswrdohMV+EcMWUT3SIHQ21rMVdL0zz/yd91daYbdcx7bPr
	 FMTJkIRHAPHdS8rq0ZCQVSfuKu11YfK/jQYqhT1KQHH67ZWO6yphbqcfVDes9yqfWkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cIGsQplT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CSlFtI1Y;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C370C606A31F
	for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 10:47:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C370C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cIGsQplT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CSlFtI1Y
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9HmVH726367
	for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 10:47:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5BNdcRub+dlM0I04/EE4Mcfw1W//n+ZMg+R6TTc1L6A=; b=cIGsQplTfJiQ9gzB
	FSLIrbV3eb8RnevED2qyHIyxtisZ4lOvfjLCzx6kRGOpsefvmiA0PgaZbRHxOGuG
	Kqm92W7bRtqDawcX0EPf8t+82xQxTkMtkVmTrAYw5GR07p7s+68pz7p0kWPGR24c
	56LH8MNMDmEg0g9v1uB4BK440aHAVUQ6H8fcz1vjD0qbK/MtYVwSz6Zo/Wj4JpXw
	oarGCNZ35HBpdxTMRt0KBktmOogEVdubRnjyRI1bLrCfYJQ0seuWZh1H03OE22kQ
	MR9uFdLS2VV//Hw8gynNGzv9IumZqE4Xbv7/zzH67vQpe5PfD7jpGNSepkARgLJ2
	mpReqQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuhta1x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 10:47:11 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-53661e036a2so9417811cf.1
        for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 02:47:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797331631; x=1797936431; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5BNdcRub+dlM0I04/EE4Mcfw1W//n+ZMg+R6TTc1L6A=;
        b=CSlFtI1YgoQ8X3DXyeCALdHLQfUJMSfT65fNyBsHMOpv9fT/XJHKT0yPolLPO1TgO0
         +2u/4NP1P94+vxJYyVTr+5wiiNKjeOupWtRGjBP+6fFKTX1QOXlEvSybI0SqcPCa69Yn
         QNy1vypPh5J/iD7vwD8d6YeflD7dFFdzq71cxSOGqThJ1WOqkdSt2f21ihjmJZG9ZMZC
         Tcqa41z2WCWxeYeqVDPU6oX+ymrE1vImthOUcIL7Btfm+twsuZzatino6GdvisM5WuDP
         bLC6QnlBQQcVOUcEES9tWlDfj6/FPdgodrLBwIg4uDlvsQzoS5OaVz6CU+ErimMYcw33
         SqFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331631; x=1797936431;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5BNdcRub+dlM0I04/EE4Mcfw1W//n+ZMg+R6TTc1L6A=;
        b=RezMBG/gHY2Bo/OBszUqUaJo1ZNppAeKQ5E1liF0MDaIl+rbQRvSKfWac2szCH/FvM
         ehs4xSayRkpJyB/h8UO3t1G32mDdhHyp5jvrKmYginlBJNTA4/OgazSDewI9g323Bn4y
         vIutobdwyYNjb+doAyqKn95IPSjdMt+3+3HfUdfVSFT68N7tFEmnFZmAbuGsAWUsZiSy
         qiCBWrSEOVlz4N+UKK/E6fXx5bU661/jO76BnPLe3FQH0qIOWjLmG7ajMKh962hesho8
         J8VLQvAEp/+0SAzGpXBz8IyCybqz17AOQiSvaS96gdCtSWSnBsgWvWvEZw++wUdF8Bn/
         vidg==
X-Forwarded-Encrypted: i=1; AL+hErGaE/Tmn+4Zjx62i/dxJzGfy/j/5RnKqV5T0P2ibZ5MXEUgKm9rbGS9mBCnlJZdKidtnzD+aE3FxyATgZM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmaLtMm50+a7TBpjDPnvvLl0FB2ph6+JRkHIFEXBO1+Ey6H8Iz
	+EzHkw8GPGE/ABNnGDjUgs+WdrpMQqFXWDVfEn2OlCbvxW68PcKx2ZmunW/66EhEuWDXjYd8ZPS
	QbbGYZ5P8tprRsM/hRX2PHAvUyz41YXH4j15iKJi2+I0ALx84QAibh1d1oeQlQf6LvWc=
X-Gm-Gg: AZFdTZfPnOoXZp0kxk1KldaSuZ+g3myxeU8CUDDpqqGpq14nMvEcBT400DdZSyCUzo8
	/Y/j/hKKmEyk2d5rRDbPGou7kp6XyhTd6RqoGIkW7drEPKf9IcuBvTqSHlKYowwPqudlEprU1Xj
	N88GEMN6CNJiyORvb9a1aRpEAw043627jyEfgp7r0OIcX7NKhhr//+2XPN+KtZZNWDRc6nKEl4V
	iBV/OAFwkKUSRxa/SKiw+6K4l/AHAtGUZMpDBzMqMRl5MsAYzXRHXdsHIo394eqYFb0ZchYP3jO
	AYBV7TS855B3SoTwyRVDU5oztPglchpqFnaRVyVCQuiK8ov2j+AvXNc0Bnb3WP9U8xyMEssTQFe
	opzP3OtG1fUAPELJK+D+N5HUOoBmYxEddvf8bsbkK+ytlsG4uYNU7wqHqqYEG5sF5G2kNjRATMd
	50qWe2qMdmn0sOOuCTnw==
X-Received: by 2002:a05:622b:206:20b0:560:36bf:21a1 with SMTP id d75a77b69052e-56036bf3b1dmr3251361cf.60.1797331630841;
        Tue, 15 Dec 2026 02:47:10 -0800 (PST)
X-Received: by 2002:a05:622b:206:20b0:560:36bf:21a1 with SMTP id d75a77b69052e-56036bf3b1dmr3251231cf.60.1797331630282;
        Tue, 15 Dec 2026 02:47:10 -0800 (PST)
Received: from [192.168.69.207] (pmd666.hd.free.fr. [82.67.153.177])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e8f5815sm2694098f8f.24.2026.12.15.02.47.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 02:47:09 -0800 (PST)
Message-ID: <ffc1bfb6-be53-4e16-b27a-2e58a6879773@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:47:08 +0100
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
Subject: Re: [PATCH 0/4] lib/crypto: mips: Fix Octeon SHA on little-endian
 kernels
Content-Language: en-US
To: Imre Kaloz <kaloz@kernel.org>, Eric Biggers <ebiggers@kernel.org>
Cc: "Jason A. Donenfeld" <Jason@zx2c4.com>, Ard Biesheuvel <ardb@kernel.org>,
        Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
        linux-crypto@vger.kernel.org, linux-mips@vger.kernel.org
References: <20261214132952.11288-1-kaloz@kernel.org>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261214132952.11288-1-kaloz@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MiBTYWx0ZWRfXwrJr969OR4cu
 NK2NI3rV+Rqrs7v8IzBUomWG7S5yRv9tTkwzlomFDn532a0bnlEZc3cPlx68LnUGNhxCGAYy4x4
 14VuL5eWAN1nemX5hSWtj/1Pt4km3sjlLSjTdD+e/Lg+Gb9AD2lM5vVIvvC8gQyM1HPco85fex4
 Abd/4xhCuIlK76IWEqnluVw1tKNOMRaLxECi/6gC2YmHNaub39Zk1wK5JAncmzomedsmHyDW/w0
 kz1eoUgNmtLuNcVRBqp+eclFvnbv+VCY82yyfGKh1q4cb7RkJJUBGTNrjxD+BAsc7gbA71yIaIE
 AxxBI0cPy5ncImcckoDbMVaKr3lNtE5stK1fZ19zkgynh62GWsqb3nKm4aH/DrIVg5taotvjtE5
 +uW88e5zBjW8fKLOehvd71ajvVXkthAq06vCqRhGS19lLFVrhXFl1YkCRPQuVpaIwX2xwNW6qD5
 ll9aLPRUVw427CzB3RA==
X-Authority-Analysis: v=2.4 cv=KZ5HIgYD c=1 sm=1 tr=0 ts=6b211aaf cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=1tSEMpTH9XP_W59IOagA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: FoHpZHfPOuiFrwWDg6cG-sRTJpvHaQnl
X-Proofpoint-GUID: FoHpZHfPOuiFrwWDg6cG-sRTJpvHaQnl
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MiBTYWx0ZWRfX/tV2A5i4J8qO
 Um+j4i51yBQ/Lc+xG7qv6G2mUoxUOALRBjUH5R3nK8d5JJ3vrQvTAHhx42b6OYOQ2TpzkWEL2qL
 IKKlh3Q5xrVRlcGYqOrs9MM9S4nLjzU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1011 malwarescore=0 spamscore=0 adultscore=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150042

On 14/12/26 14:29, Imre Kaloz wrote:
> Commit dd2a4edb26e1 ("lib/crypto: mips: Disable Octeon SHA code on
> little-endian kernels") disabled the Octeon SHA-1, SHA-256 and SHA-512
> code on little-endian kernels, as it could not be tested there. This
> series fixes the three byte-order bugs that commit describes and
> enables the code again.


> Imre Kaloz (4):
>    lib/crypto: mips: Remove duplicate Octeon SHA macro definitions
>    lib/crypto: mips: Fix Octeon SHA-1 and SHA-256 on little-endian
>      kernels
>    lib/crypto: mips: Fix Octeon SHA-512 on little-endian kernels
>    lib/crypto: mips: Re-enable Octeon SHA code on little-endian kernels

Series:
Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
