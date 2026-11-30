Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796040567;
	b=LQAi4MXUbV9hq6EtnfcM+nSDqhASAyZ/Ny9UIHpzT/Xx4gDGb1+Dx031uTQzicsQMPzG
	 IGRf82lv6EQHm7sRKzQVxRaXHm0Rlt0s1zTCvcZQ+gpFbVhUIhMEtRlPtAZ4RRB9SaCwH
	 +VZsJEYVSJOpmlYY3JYr40cGhibZWrGelo0zYz6kFuaIMT/eiE7QNsh2tFYLyswqHYCqv
	 Ja/a+7zzJzZlvDer0Za4qPpqenxJ7oqWINaMPcFcQ6Q8SnvT+ycU4fTvpWnoemvaJ3Zz7
	 RMvpxQ4MHoYe4ucJ3/sAdNzxsguclAugzcEWl1KCVKvQ9Yl6bKaUJqFYJ5HK16m+lmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796040567;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IloxefkNwV6VK3uJpw9b68dLbSB+GpIhDCL92Hjf8zc=;
	b=RoJMG8XxTehv3i7ogWU1FpUacRfUh/hrXulDa16wAWUpN5a5UZcSK/qNZDmlKVxuFjJa
	 SdnC7+5yhM/1IwK0E/5D6lE2uoylRw1RoBca5QVzOnQPXEPCNO0/+9xd4ii+KXsSkVb4x
	 ZJRc6niI8NpjCUGwLsIUdl8QLTBbTLbwZjncdGR5gJNr7AYY55KLGrmciK9LvkjaDuaID
	 1R3sK0L7E3e7Rhc1SV/4c7VGOvv7Lvwhnavd0vm95eZZBWeTpz0mx6leYMVPqk+R7Qbnv
	 8UgzNQWnMaN1BH3BVLuTlIMf1QLzvdtMSKpSkWjTf30QEoJxXuxvXhIXf2qT4j8kKCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PPDyInTz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="i/V945G8";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3509E606A680
	for <linux-crypto@vger.kernel.org>; Mon, 30 Nov 2026 12:09:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3509E606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PPDyInTz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i/V945G8
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9UqrC2375753
	for <linux-crypto@vger.kernel.org>; Mon, 30 Nov 2026 12:09:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IloxefkNwV6VK3uJpw9b68dLbSB+GpIhDCL92Hjf8zc=; b=PPDyInTzZ4KYpsd3
	9wrCDfJP8cbV1IUtXe07gMv5Wti3lLnNqbj7Lu2bM0koYFqjWtLW+SJdwOMhVDwY
	3nRCPGqaoYYemLeNtfQL2PMWT6oFWeJS/wxhOVC114tqiCIBfo7GE+m9yRB16Fye
	wsteg3VuERvekXWfsCavq2s2OrmP3xOKWUngnfM5n04Fm2T6/u4mufyPSKPY7LhW
	Jz67k0U2YXGydJ0gdcFNuOE8RAyJxWMA8fQkz68f3zOvmhF7b0OrFBlhrWmIrwD9
	qN/HYPAb81XYPkOJ0lqGsNh3YacVuNKNxJ/aKR7Pvz/0XmcaTYRMnXPSq8xYonna
	iKpjhg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j96c0rpfe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Mon, 30 Nov 2026 12:09:26 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-945e8a244bfso103166685a.3
        for <linux-crypto@vger.kernel.org>; Mon, 30 Nov 2026 04:09:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796040565; x=1796645365; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IloxefkNwV6VK3uJpw9b68dLbSB+GpIhDCL92Hjf8zc=;
        b=i/V945G8h92Xrs8la0WQEfRZCYlqa39ihkdG4cOu6LNggfjGwBxVWqZo+BGp3GiLfg
         K0ImPEDfNLo3rezg5EGdO1c3Y7ohEWd4uziD5DMA8zsFM+MlDeCwE1/cT94CQ2rOV/tW
         gjVpSPTKDgio6gOO9aQrWepyQqcDl+cllxJXJSsM40Rk/8f6da8n9GmmM4ecTEDTgOBY
         Rb3eozhGnBkFNHEmIZ5x6s/kN1MChBK8juRG0k78lgg5c+Ake2fAKHeHI9aNbrqJ0ATt
         TUpZBcz3YDm6UYeznY9+GMdX/Xp91N5reR3NFcI9wCEg+wGA+7MNxCcrZjDQZBcFl8JE
         7Oow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796040565; x=1796645365;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IloxefkNwV6VK3uJpw9b68dLbSB+GpIhDCL92Hjf8zc=;
        b=deRWzT0zJyTuRnP4aon597EZyat/7H7P2TS9Yyq7iInwj6YAp0pEe9BXeZ+hQxw17V
         KTdGGOarFYlx5hZSj1qVLYjhtskOpVqnfhv67IiVur9U3Gp5tah1Nw3CofQQHNKqg2HV
         i7hnCyuNfNlwgPAbgtlOD0FmVicom4+WurTyaFFBOdC7j50arXhdQ9kBYY8V8/J7Jwfh
         UN5+SAOnmAmKDCi8ifKoATiPC2WdJGYoCNEP4vGxzbgSI7JwVylTKDHQrG7T3h3PqKZn
         0KaRv/rIniMf21N/82aaeikPF6JAzp4Efz70UhDOIT066HxZTjfJmi6CzCFbvFkbD7vR
         8x2w==
X-Forwarded-Encrypted: i=1; AL+hErFXRJO2v+S8ejch6RsKnA8qiwk0I3aiJXDQR2yhSOKNSPwcngM882uQLupTsW8MGAad2p6Kzjqn0XH6ok8=@vger.kernel.org
X-Gm-Message-State: APuU4Z82RFrOUOwmxWmKhyQpgAG9rOJ2Y0s2egit2akBnYO3nqhjZx1G
	l/5EJuTKiZuc4b4xFroZgnAuWfGfxj/MA0o0YNrqgaarkaFXDiqq6zF5J1NeuZrg8X3c/BWI7Dq
	+fMlpEsV4WPFva2xFY6VSZQQDAZO1koKm3a5XH13jlomq392velQHpYgyhWObBnS82w0=
X-Gm-Gg: AZFdTZfAnmT1ouWPhSFWDFJw1WdX/pw8KnL8fu9lxmCCj/XgnASeV2OW7MdAiEEB3x+
	leqvmVWFNbX9qOuftu8rgoYYvxHgeOam5z7EyW/VAqlyNT7eSfuIk7T4N6dR0visiy3vfXZrt6l
	F5/UI1bYIhuJxTMoeWoRC7R/PSxXjR5leavNnAC9FsnAWnS3QMV6Z3zRQ2f9QKtA+1qD4aCa6OA
	gauDgTT0Zvog/pqWvA/2ck3quoQjDPcOKCPwi9HlOhc5vBFunr0/LwKe6tvLHRH1LgKg47UVRA1
	8wTGORfPxJvlpzD/NAtOOjhhGyQE9scjUAfCxhwk+/HhmY3nHk+UPF5RxP/+tL0SjnuG+3UVTZa
	nl49Ebz3FWGFKl4Ey/Sje+xDYnGQO0iG+HbdNwHdF4MG4VdbHppxflcxEYoxcnMDFb9COF2Y=
X-Received: by 2002:a05:620a:5632:b0:949:a1be:c22a with SMTP id af79cd13be357-949ba9dfabamr5534603885a.3.1796040565333;
        Mon, 30 Nov 2026 04:09:25 -0800 (PST)
X-Received: by 2002:a05:620a:5632:b0:949:a1be:c22a with SMTP id af79cd13be357-949ba9dfabamr5534597585a.3.1796040564784;
        Mon, 30 Nov 2026 04:09:24 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513acfeda1sm1206494866b.6.2026.11.30.04.09.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 04:09:24 -0800 (PST)
Message-ID: <34fd1f24-0bc8-4b72-9544-ec4d74312232@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 13:09:20 +0100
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
Subject: Re: [PATCH v3 14/14] arm64: dts: qcom: Add Samsung Galaxy XR
To: Stanislav Aleksandrov <lightofmysoul@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Alim Akhtar <alim.akhtar@samsung.com>,
        Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>,
        Stanley Jhu <stanleyjhu@google.com>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Georgi Djakov <djakov@kernel.org>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        iommu@lists.linux.dev, linux-usb@vger.kernel.org,
        linux-phy@lists.infradead.org, linux-scsi@vger.kernel.org,
        linux-crypto@vger.kernel.org, linux-pm@vger.kernel.org
References: <20261125-halliday-dts-v3-0-5c8311c0b70b@gmail.com>
 <20261125-halliday-dts-v3-14-5c8311c0b70b@gmail.com>
 <87280d80-9047-405b-8dcc-11276d34d2dd@oss.qualcomm.com>
 <20261127231445.3623202-1-lightofmysoul@gmail.com>
 <9189f45d-571d-410b-b562-beb7ff07c9ba@oss.qualcomm.com>
 <20261130103715.791471-1-lightofmysoul@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130103715.791471-1-lightofmysoul@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: rAwhsIlIzh2kx7A7HauOPQvX4_Gbk6QH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfX1/6FU/dYtg5W
 zHO55ZlqFOStZNfn6EeMM+pIFmyVV7I5VfcvL65WB6sLeW3Mkt26HzA2qJ82im/OwH6WFJhAZos
 2d8aGVS+MNo9HSddVUY8bjnMuKgVv+0=
X-Authority-Analysis: v=2.4 cv=OvnaWC/t c=1 sm=1 tr=0 ts=6b0d6776 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=jk2iGotJ2Xi8wipvegsA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfX/fA6iKnzUasP
 M+j8DFHde2z86jQfdO1IR0pjLNOObTzK24/mGxcB2LT9E3rQDoH1ehZXVHq7kTn/zDLo3pr0/eL
 lkc7XbiJaOgyAMu6+tIleP8QbDfW5qsvnl9jwZL6o/i637uroMqTxW2QxIiPCzdfYAI9uFCWmd6
 CzcrLd0G+MhyR22ki+XoEcNdtje9opquIRL6dYdKd8t+vw9cMVy84U+/24IBvaMyfxoWGgwc70M
 lTQx45l9mCkH/v9sRE0GV7rCcZvAo/SHkgkotY90V/52eXX3RRO2u2aYslKnN2J0E6JmPH2RIk5
 0gjxL0kUZM5aaUs/p3UGCXDGC/s3HIzTnWXSGV+mlnh47ecNGbf+itW0nNQ+S7M4MrPD0qc2Nmw
 iR4kYDDADxxYjxYRLJHgK8Ltct0Nyw8j9JfJbdyZHjj9DAzDWvjWIfkRhyo0dsbkX7diIaTWPVQ
 4ZztI3xlyRCuXfRRYJw==
X-Proofpoint-ORIG-GUID: rAwhsIlIzh2kx7A7HauOPQvX4_Gbk6QH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 suspectscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300048

On 11/30/26 11:37 AM, Stanislav Aleksandrov wrote:
> On Mon, Nov 30, 2026 at 09:40:08AM +0100, Konrad Dybcio wrote:
>> Do we know if all of these revisions shipped in production?
> 
> 1. The vendor firmware has r00-r22 and r25 devicetree overlays.
>    The bootloader selects the highest one that is not above
>    the board id.
> 2. My headset was bought very early. Its board id is 24, so r22 is
>    selected.
> 3. The r25 overlay was added in a firmware update (I610UEU2AZCI),
>    about half a year after the headset release.
> 
> So, I assume that only two versions of the headset were sold: the
> initial one with the Sony panels (rev22 overlay) and rev25 with the
> Samsung panels. I do not have a rev25 headset to confirm it.

OK then it indeed sounds like we should support both. Let's
split it up.

Konrad
