Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797227545;
	b=kV6jwrH5n1q8M+kjHgCYaeL8gGN9dPwQybN5GueU1DW6y77ytuCaPUdh4Y2rnuWNWvW0
	 Z0KxD4bUCik5bcMXSHRrgltbbec7idWO/wyliX1c6YvfliOlf3kbgTWK7jlTDkKIP3xSY
	 Uw0UvLm7WRuWM+go/wUxw4zuGqr17KLOVNxJxHTAPRx54Vw2xXR5f/kEiaCEiX9/KEWbG
	 eiekGZjOAqePFTOcXuAb/N/Rjp5yyTI7uYdf8L4FAIXbDCodIiL64wX9QGaaAoa2Z+Tb9
	 Klj7H72sfVlnTbGiH+l72R7+nhN5vwnl4XiSoJyilM6E851g5MpzSJ8TmTIw+CmSDOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797227545;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=5GjIBxlB1Q4QxfKm1SFiOsQaKffpqP0NM6YDPCizSus=;
	b=E2hrNzoWVrfU51O8Rj0cnFAQs1+CEF5/tAxMF/P4l9aS9i17bgVwFgJ+q0XNulK6molc
	 j+VQXYqws2Lkc6aIPS+8eZ4yQXySz9fcdfNpp8IB+s3Zkg/HoLYm/FaqzS9XsTEZMv0Dt
	 1ZPu+8QBlx+dix3+Jmx21ZjObxeIWaZap29ppmLUz+2qt3R/s28s+SiKLyW0By8ZKf8WD
	 qQgPQV46ano9EFho8JWiwe9Livo8a5bvHmp/rS5cLotAkI4CpsvfqsiILrWA6320OeDzs
	 g/vu0Bc8zTYEMUO2GpWiY1VdnIyAfez2RF39ezhbgkGajer4b+mBBaNxl1OkQvzARAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GWP9je6O;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B98cnDM9;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40713606A329
	for <linux-crypto@vger.kernel.org>; Mon, 14 Dec 2026 05:52:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40713606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GWP9je6O;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B98cnDM9
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE3f2jI172967
	for <linux-crypto@vger.kernel.org>; Mon, 14 Dec 2026 05:52:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5GjIBxlB1Q4QxfKm1SFiOsQaKffpqP0NM6YDPCizSus=; b=GWP9je6ONP9sPp0b
	Hwu0jTn9L29Jc9UjdB8R/8ydWVSfS6plaXOmX7E4cuenVBU1Nk9DvIieCjh575xw
	OQJKDnZUDYQYSpwgsxe29qjNYIrovcjV4GL5G6kBJb6LEBqoazRWclp7Ib4atvrt
	Cs2Yywj4cwHSk8X2cu/2CzHHofc8BVpUzhR7jvXlxLsY55hKGYW5jNs6MBwNngbZ
	s3hM+2ffdbU0mmQf6RJryHil04SXLyJg+8j4PHOgxlsm3E/tzRzV7Nq84Y7gqlnW
	jf6+H0X9lXEHT+oXWaDtC5tY26eGJ23HGwyeY5u1hOpgBuyzwk0PGxXKmzWfJu2x
	1x7IWQ==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyhkvhhp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Mon, 14 Dec 2026 05:52:24 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f03aa5ff3bso14468015ad.1
        for <linux-crypto@vger.kernel.org>; Sun, 13 Dec 2026 21:52:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797227543; x=1797832343; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5GjIBxlB1Q4QxfKm1SFiOsQaKffpqP0NM6YDPCizSus=;
        b=B98cnDM9psROdpOYmw4QLuTkzGBFcy1FcwDZyVktyeNyH/FhJC9vkQCQRkvebxzyby
         eCszuTC76xL5eSBklONYGnYyNEdRaGOuMJFh9iHoP/n610Ukr7cZzFrfO6EEMgzWGrK5
         HBtAie0a51G+HAEqVnVC4UhrcRC94P6832jnqtBNgpqo62m2XIiafX/PXxbFLRf5jb69
         RaFB+S0U56Il9VuRv3tHtzPsM/ByXDXnPtqDOgH7HfyyF19gCv1YO9fWEMNbNIE+uhYg
         S4Sbt5QW0/Tn4jh7f9ZG2AuHRHx9WwRNqwSSIdaeofgb69dC1kxsSoLD+gCZDxa7zizV
         ys0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797227543; x=1797832343;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5GjIBxlB1Q4QxfKm1SFiOsQaKffpqP0NM6YDPCizSus=;
        b=gnCa7mtkcpS5CA7OhgDprm25YaUzVogo4UXoOiYcesuhUI9597MRE6/mj3EsyvNsEr
         kUGgjcDkH5iLa1hjdoDD6fzBB+8JryIED0b80vB1iujKsdy9GwNffXnf2asKUzTKVl8d
         LrzJw2jdzeckhB3lSneT7LMhUam+5gp44Z3j/iWW8HxG8EN9HFvOi1wtiu5sI4fl2RZc
         Z01KQJ5senhSee2kdDeH0/GgZmMQVoGAunPmvQJGRW4Ztln2IJdAwM/YcYovnkGw6b0n
         VWzzC3PJ3Y0YovGNKLa6z7FEEQ8I0cvO5WQK+Ds5m+sJEEOHS33BMySqrlcme6HoPpX8
         l4QQ==
X-Forwarded-Encrypted: i=1; AL+hErGsAss5U01SGoQp7xMppFnCHREieot3AnKmoinxOKPSNRACnc6X1gESNgdi3yekQOVUyOhCePC5BcCnm2M=@vger.kernel.org
X-Gm-Message-State: AB4q+uETTLk+zBhPTOgvWplGEQgs00pP2W+k0Lo7da/krethL0Y92rU7
	yrpxfwbuZncTCYI3A+jdpkhKo36YUJq6V7OEuw7bMRZocKjmWQcfMa1MiLlFUPPj5hBb1aOP1nJ
	6S4kRc3lbWbaZ+mVSNqDEsinIQyfSbgCI4eCnU1GJke3nviYGn0HdXRUJN8uyFTQYg+0=
X-Gm-Gg: AZFdTZduznBiVrrlgs6srzoOKOaX/VKPBpTNtfvrYDlt2yA68evZee2nxaF56WSeZJi
	Ir4OnMxVXAvJrj++OCkHTlJlQt4P11rLGHmAntNI6hWLlfZJS3VyLnZfrG1Yi7qvIO5lfbqo1a2
	nKGj8u1HWAau32ITiFrz+9dP0lOVJDPiNe2RkgmyKeZwrbaikO/N1Bb838lgh5gcSWX22ziGeQK
	G57ZHwEEe8kMJXPpy+Szx49APvRY+GfALzGZa8qACeytMv4HyUXuKYHup7YhBtGvqm/Pu0mHPx6
	XBFdXTGyvsrmmWWUdb8juelkDkRvmGZV8Q8xtEDVMxhAvYBfEjXLihZAf/b/tLfpXWSt8nmQr9o
	irT6fUmrbEupFM8oR3XDq5AHmOYl4SteTz+AOm2e6HFuhYJ2fzMV3emH5yauK0Hqkjm5Tojk8YS
	5oTHSb1hCCvH/VAg==
X-Received: by 2002:a17:90b:2dc5:b0:3b8:4bca:bb1f with SMTP id 98e67ed59e1d1-3b8e0717dbdmr4707926a91.67.1797227543092;
        Sun, 13 Dec 2026 21:52:23 -0800 (PST)
X-Received: by 2002:a17:90b:2dc5:b0:3b8:4bca:bb1f with SMTP id 98e67ed59e1d1-3b8e0717dbdmr4707913a91.67.1797227542681;
        Sun, 13 Dec 2026 21:52:22 -0800 (PST)
Received: from [10.92.162.102] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf0024c1sm15027977a91.3.2026.12.13.21.52.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 21:52:22 -0800 (PST)
Message-ID: <e03329b4-37a9-43b0-8b44-4cc360491b0e@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 11:22:15 +0530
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
Subject: Re: [PATCH v4 0/2] Shikra: Fix qce configuration
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        linux-crypto@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        "David S. Miller"
 <davem@davemloft.net>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
References: <20261120-shikra_qce_fix-v4-0-5249e31394ce@oss.qualcomm.com>
 <ae3ce68a-162a-493d-9f08-f2fb49d4d5ff@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <ae3ce68a-162a-493d-9f08-f2fb49d4d5ff@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAyMyBTYWx0ZWRfXwGMBHWy6Rimg
 D/6KGrZv3bw26Gg8XLGyTGwTLxQDuALsM72uryQXfZ9zyl2EGwPsZATEcoZgFwzDw7WbvUKMjqW
 vUK1yl9gqbiu1pbGgjW8X+C+938Z/14=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAyMyBTYWx0ZWRfXxnIsLQZvKvtv
 7OpDiSl858Ch90+QII3NmITjfba28SJdFj2TqFlG1YT2d1SV4k68LQyqdmCObksQaeDrihMMbqq
 d7LwzOoW37srIaURg4jDYcAaKDoWviXWoRlU6EyqF2GzKua7aAOprYktR8MDuh5C1/SXEET+/pC
 MxzbnksGNqSpoR6Sy0P2/5+S+i+y23vBLJuso57vqAvRvqtAnJpbowDjG+oG9ybpQcyM9x3IpWV
 9heAEEmnox9+jBz2Fg9r2zFyxrn2G1qRO/vMqqbdxy8nCnh/XKocujMSQJ9JcjphgqRONjpPvCd
 atYcUlfpP+UAw7a0lZYtYMg5lLzvGYrHCLFDreod1SRP0M4JisyafvbUxyV+9kCkTbznmW0rqkg
 EAHLN4X+tmHWpDf3/ZePl8ZyOUJRbpxATBFL7u3GSOT8B5mooW9U4nuNYSvTIK5OVu3a2tHnW3p
 65NSYm3b8tNU1xqoTUQ==
X-Proofpoint-GUID: N3UqqWkY5aTbh0rDS-AumamcOaiAf2cj
X-Authority-Analysis: v=2.4 cv=Uo72pOwB c=1 sm=1 tr=0 ts=6b1f8418 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=QyXUC8HyAAAA:8 a=DpEX4kbBojN0pX7LdfEA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: N3UqqWkY5aTbh0rDS-AumamcOaiAf2cj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140023

On 01-12-2026 10:52, Kuldeep Singh wrote:
> On 20-11-2026 16:59, Kuldeep Singh wrote:
>> Herbert/Bjorn,
>> This patch series fixes QCE on Shikra and targetted for v7.4.
>> Shikra crypto qce binding was consumed in v7.3 but DTS node got merged
>> in v7.4-rc1. It's important to merge this fix in v7.4 to avoid breaking
>> backward compatibility.
>> This series updates shikra fallback compatible and hence, both patches
>> should go from same tree to pass make dtbs_check otherwise patches from
>> individual tree will break dtbs_check checker. If dtbs_checker is not
>> blocker, then patches can go from individual tree.
>>
>> Bjorn, will you be able to pick both?
> 
> Hi Bjorn,
> 
> Can you please help in picking dt-binding and DT change through your
> tree as there's dependency and both are R-b too.
> Picking just binding change is making dtbs checker fail[1].
> 
> [1]
> https://lore.kernel.org/oe-kbuild-all/202409291949.Ryb99sXg-lkp@intel.com/
> 

Bjorn, this was initially intended for v7.4-fixes but seems cannot make
it now.
Can you please help in picking the series for v7.5-fixes?

Please let me know if need to resend based on latest linux-next tip.

-- 
Regards
Kuldeep

