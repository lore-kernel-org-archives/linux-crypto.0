Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796299144;
	b=5axcf3Bg+Q40zZ3K5EKLr2iP1WqwtNS/zUiWknpxKwmzu6/7u7MHS4DUWcu23gPYJsxr
	 fMIG18FDQCwmRP+zOALAyn9mzbYsUMre6TRKXMz4Hst97Dcxivgjkqr4fo00fI1PgJWLE
	 gNHNbuHS5V0X/8iyyWyaDYvY5rhYjt83LgPJ4FHzoWDh/dgjCXXHIS3GVMmCDmo6HdBw/
	 FHh48gQOiF3XjeK+rGLxro2S1mjkstqQ7D6ZgARu5WPawygpRFij3n8PRsTw1uLJ3Xu1Y
	 AqMnAmteOw0/ZbQQflRzCEWuDZCCfxnD9i2GKxiocgICpmbxh9qW5h55LQHGCV8NW0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299144;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2AHtiiMzWKMBfGMFsrUaO56FxgYw2AJl3FUb/nx38jo=;
	b=B4EOnXBJNewRXP57ymIESnP2dLAfwAa/+6JtUp3sdZGK2/qJLWRDNwqh7BczzE2GqHdt
	 tegzzpGUN/Ebdhspio7ighl8pYEbxSJ+xuzsdEn0bxp36gAkPBh+K01fpRDjHJHV/h0H6
	 tqh0XAij8YIIcJgalYCveTQr25NjRz4v1BOva0xIvYGXwlHI/HO2iz4fxKYCkKygHOHBd
	 S5Qdu6RHDD9dzbgE11M3YQ4rkmgeBjJR5PHaPU9s2Ob85T4FVxO+8m+djIRsr+0gmF5un
	 hFgktDIoOC69v7h/j9mQvpNgBSljGoUBrmzNtROmCEHCXYB84H/KpntP0X/jgC92KAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YHfmGqwi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dh95Mfo+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80E21606A333
	for <linux-crypto@vger.kernel.org>; Thu,  3 Dec 2026 11:59:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80E21606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YHfmGqwi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dh95Mfo+
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGdtZ3324099
	for <linux-crypto@vger.kernel.org>; Thu, 3 Dec 2026 11:59:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2AHtiiMzWKMBfGMFsrUaO56FxgYw2AJl3FUb/nx38jo=; b=YHfmGqwiN2gRV5EC
	KmqzQCFESACvgfSeYRa6tkI42VptVZw4e19diGv8yZlbVhYbq2Hz912k/ZW5bC6n
	ELhVwrYTbAgdJvliZe6XGrlLfTZW90MjvQYpPiqX79Sze+DWRyJACyd5lIrUKjPE
	nZ7a/87lUEpd8MbmB5MNZqPXo94nXi95o9yJcSUHXQx1R80CDDUuxpMzb51s9Wx+
	/gUzOng7PxuEPs+SnGq7kKZZwv1N/V/mPDeOSs5lGnamGPyZMqfv3PPA8Qpr1I5w
	wFe0SR+ZsHA1X7gHH48wkDP65IJXj68vJ/NzcN88OdClyNInefR81hOSLXjZSDdX
	uZ29xQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb1y79qj1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Thu, 03 Dec 2026 11:59:02 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-53657d237ddso22749381cf.2
        for <linux-crypto@vger.kernel.org>; Thu, 03 Dec 2026 03:59:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796299142; x=1796903942; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2AHtiiMzWKMBfGMFsrUaO56FxgYw2AJl3FUb/nx38jo=;
        b=dh95Mfo+KG76Udh0vu2VKMnWm9P01u3PXu0ablyvoxi+KD6mHbphgoddd1A8KTwVfO
         UgKGSJi5oB6GG5OsMkrw29jCQImvYB6hzOL+yYA+izZCD8bcXKblpwhb4TU5e7VtFEfP
         FhVnTVetgwDzuFdJp//SIpMhP0RluTBNSShFswIdqEKzM+PiwjZhcCwdiASa+onWDY3Y
         PqqGcY41+diXwY5fGja56AXxvF9FQSJt6ON9BOPzUOvKYg0nMRTwwG7DRGB9vKB1QL2N
         Mx0JeTJtANPjVUL0admQv2ytEkk0jR9VXqHkRmWZMjW+//dyFJbKp0PpSwU8saBS5hob
         DoWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796299142; x=1796903942;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2AHtiiMzWKMBfGMFsrUaO56FxgYw2AJl3FUb/nx38jo=;
        b=Jcf9DrAxSJr/qNA1Ac19NDu/y1CbL5Tz2Is5aDubXyIkUHhiytiZbWrS1Gl5cqmQHZ
         86QX/WpGbaduLCPB0CGNsUjTzLJI8uGEHvbf57kMBlon1dC8xTzDhpnWcUBuyWqeYbeW
         3BbWNQdQrB9nB6iMzrd1j22j97DhOmj4D29J1OWWKV5AG4NBOkSbaTwBbLMUNFCYDghV
         mVN74VAqlXj1zihzLsH9oVRaThXVEt46Zx7RFBEnDwu9NJpA2ugHXH5Ap9GF6p+KN5Wk
         YyQfQeY4g2nybX0alOU54O/OHP07xi14RU5UdNjSjw+mCir+8qe+EWhumUlh9putImbz
         Uw5g==
X-Forwarded-Encrypted: i=1; AL+hErFeMy/wkHKv9+BVmo5l983Z9KWUa8126bMrpBuHjwgbJTG4u0UA2cVIJJwJg+JVz32/BzKF6mKecNT2I7c=@vger.kernel.org
X-Gm-Message-State: APuU4Z/MzSl1NpNPtdDctwBJ39Qnr0EVQZYfWKytBLFriLC60rrN/Ky4
	rzul4oEkRT1L4p3fKp47W1UU+DCsTrJyh/vliX1evGU8qgEW5dwIdK+HlH51ggSRr9gNWmXhHxi
	MuiJhKZbFMtvfD1+5wqmt31huGDCAqMX8Bf/AJTCuyfc2xZLIAYnxGAIuPDcnKz94gLY=
X-Gm-Gg: AZFdTZfOqxAHHf38gtQ0zaFr7nixsY1idQ6vy21jS9pY+zqdHwcl4oNxesrCDhlki6q
	CkeNCeDCZ1tSkkC/GSZxaDbtxWxRNMd95+Vp+jQGSn9E1zhJbqhF6w1UZvSu9amFpEFdRz0P02u
	sTHb11+CSTuEZAXjLYMJnZFgsSmFYMTSg0c6+xi7NP4p3l7YfGQTVJBAY75i+SY2+WycB9sAuzB
	WMThSf0OD+qHYNFvWF1FRaLUp3yRDd/RezVxqyLARsZoMcCXvV+wIHnepoumsCKTrRr7Nhaf1Ik
	E3fEAYGON8y9/jNS1N6Pf4oeZ1B7PRL8i72hbJ+NjvszvDRB+bpzXDOl1e4/ys8ozP1zvQoYFEk
	GpK/Izh3G5z+Jxrd/2g8Y0OyesNpB3GJ8AoVwbQdORqlFehQNgqRS+F0QXHXiBSefzUzTDA==
X-Received: by 2002:a05:622a:e31a:10b0:536:61d4:cc80 with SMTP id d75a77b69052e-55e2ab58127mr16847311cf.5.1796299141746;
        Thu, 03 Dec 2026 03:59:01 -0800 (PST)
X-Received: by 2002:a05:622a:e31a:10b0:536:61d4:cc80 with SMTP id d75a77b69052e-55e2ab58127mr16847141cf.5.1796299141295;
        Thu, 03 Dec 2026 03:59:01 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae661b3sm1447819166b.16.2026.12.03.03.58.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 03:59:00 -0800 (PST)
Message-ID: <1e91ce1c-3774-4d47-9792-a483a95413c2@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 12:58:58 +0100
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
Subject: Re: [PATCH 1/3] mmc: sdhci-msm: Enable ICE before enabling crypto
 support
To: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Eric Biggers <ebiggers@kernel.org>
Cc: Adrian Hunter <adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Bjorn Andersson
 <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, linux-mmc@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-scsi@vger.kernel.org, linux-crypto@vger.kernel.org
References: <20261022-qcom_ice_pm_enable-v1-0-f7a84086c651@oss.qualcomm.com>
 <20261022-qcom_ice_pm_enable-v1-1-f7a84086c651@oss.qualcomm.com>
 <20261024182904.GD2553@quark>
 <172229a8-a4c5-4103-a38b-e4cce3f18718@oss.qualcomm.com>
 <20261113035858.GD1742@sol>
 <304e72a9-2def-40c0-9314-0b7413e45e17@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <304e72a9-2def-40c0-9314-0b7413e45e17@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0NyBTYWx0ZWRfX+j3N9rG7TAj2
 Nr5C7nEUH+d2BzigvJNcli+HOOJASrjr7iS/LRCQ+54qOic76rKqsTZXDUMxSSpVzVynl4uUXTf
 uikSSbj7Cqv3+27Y89TUCFszjBjj6q90i0Xr36ysQrtCnFAHGuLJkA7Aw3c/eMjQIxq3ujvVEjo
 LB9Q0iZV4v/+znwcjRJ3c2FKO9g3rSZMcP5+P5oSCInnJkFyvwW7zS80l2o3ZeUqKFrjV39G/Ou
 /UN3R9riEIaNCxO8yGjgiKL6yukKQwFmquMsB81+6m4ovznm5e0MOefMYqImmo3rNTYQVdyYVu/
 Ad7VMXkuFNxI2htWWQPIv7dXY3TB12jKajfzFGehVbOEV5GqcIsVLPmzkrl7sMJ3n/Xtjyj+0Ao
 gPq0cov7zn+PjNsF0YryUV/UlWHYam1djH0e01C3AG+A9RcpoiiLl9KEjME+u+vSDk/4kQ0l4xl
 bAs/eS917w0EpfV9pUw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0NyBTYWx0ZWRfX6t8g+TJBYKaB
 A67Y//uSEgSiXdZJM43W5381BggJZQ+7cKv9J65+Kd9HNdtHKTr6ZmiktG2ddZpoXdu1jSP9xYI
 g2S/ziAlSvjIrLxOYS7YrTAgqroG2As=
X-Proofpoint-ORIG-GUID: a9JT6jZVzzAGkI1gj4l5tShGRJDMceJp
X-Proofpoint-GUID: a9JT6jZVzzAGkI1gj4l5tShGRJDMceJp
X-Authority-Analysis: v=2.4 cv=a+elZkSF c=1 sm=1 tr=0 ts=6b115986 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=xHN5GHsA1Xz9UORGGKQA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 suspectscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030047

On 11/16/26 7:57 AM, Kuldeep Singh wrote:
> On 13-11-2026 09:28, Eric Biggers wrote:
>> On Thu, Nov 12, 2026 at 05:00:56PM +0530, Kuldeep Singh wrote:
>>> On 24-10-2026 23:59, Eric Biggers wrote:
>>>> On Thu, Oct 22, 2026 at 03:21:50PM +0530, Kuldeep Singh wrote:
>>>>> Remove ICE enable call from CQE path, since ICE is now enabled
>>>>> during SDHCI crypto initialization only.
>>>
>>> Sorry for delayed response as I was away on vacation for more than
>>> 2weeks and hence couldn't catchup on the thread!!
>>>
>>>>
>>>> This change makes the low-power and "optimization" settings in
>>>> QCOM_ICE_REG_ADVANCED_CONTROL be set only once, during probe.  Is that
>>>> correct?  Those settings never get lost at runtime?
>>>
>>> Yes, the low-power and optimization settings are set once and are
>>> retained over suspend/resume cycle.
>>
>> What about hibernation?  We recently went through this for keyslot
>> reprogramming, and it was established that keyslots need to be
>> reprogrammed after a hibernation image is restored.  See the commit
>> https://git.kernel.org/linus/8b190e9c0b36aac5
>> Doesn't the same apply to qcom_ice_enable()?  If so, this commit breaks
>> ICE upon restoring a hibernation image.
> 
> Ok, I didn't verify hibernation with this change.
> Let me verify and get back with results.

FYI hibernation on qcom is at best a PoC at the moment at the
current ToT

Konrad
