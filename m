Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616178;
	b=rHNGoLSH7EibPlKdWbjRRLq1mO0aYjbwffp7+kYALLrUGKkkE8aj9GXPTswSJqBQdrcs
	 ExU2KteaJxS417LUZXYQIx7ViJH9TooAbbfdCUfPYE5gRgRJa4BqOIq8najwepUXPSS4U
	 vf7rHavR/dYiXz93jvt0veYYJFOnDpCZyooQRufBDWwjclqRFOva/oj88fKGKHRP1A1A8
	 lcM8ZaaEVEsBp9dUJYdYCmSskk76NkOJ5gygLhpKiVGvLtpiy/j/uP8XtE1vHKhiYMeMG
	 vYtuV4Oh7gG1LNmZG4b8weqzOIIT5/nVlDDbjeT8BjcUYocoNDwA6Utt15tjPzgobmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616178;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fhVgVsSd8YclfiAY3sdQsN3Ae7ZLyqMJQJJp64heCR8=;
	b=DxKUQdhfFpOfZXl6tqZ1sDAoXk0W5YC0zoCEw4/XxIeDbaRHhVyOzIz+TI9YUoJcsnlv
	 QCiUg+m73Yy5JCjsWKeigHH/JH6mBubwhwU0QvJyDJC01/6lVc1gKPlmoAy9USFtjC3F4
	 eYWXXhQ/SqLDiM84XBlUzDoFz0KILPh6BhwT+ljK+ZU/WsSC9hhwn9XdaRqYFDjIEJhnJ
	 ZOrcjy9U4B/HL/6H0JpOD3DM6NInwyHcg9mxLFabx6maB07dJUaHVzFyCAEQkfr2HST2E
	 /qfrG7d0wUrjqb0jntIzBegjg4kMLKZpWnd2rf5NNNqfLBcaQScDZobQDhYEn2jtFHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HLAxnLJO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TYCXuc9k;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7227A606A332
	for <linux-crypto@vger.kernel.org>; Fri, 18 Dec 2026 17:49:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7227A606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HLAxnLJO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TYCXuc9k
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIFtv7P115764
	for <linux-crypto@vger.kernel.org>; Fri, 18 Dec 2026 17:49:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fhVgVsSd8YclfiAY3sdQsN3Ae7ZLyqMJQJJp64heCR8=; b=HLAxnLJOGM8TuE2l
	DGJzrtg1KV5RjtdP+XEdRLIGjH2bjc8gBuczODLymRTe9vLYxiWuHCwmSk7G8fLn
	J2WPVwomUb66exRAfNtfosEYnd0+niyGCEcCrM26TQ/AYgZUP9R53iOze58wBPQK
	+LRdQSnf7mnYNWDTGRI9eSYcCBcupe2mnbzzudMOdN2dtT8noomIU2odDVDiUPFM
	HtGKsy7FrqNklE1N3u1FX2HfZVYD0H37xTU00BOIbIpLKUwIj1Fr+ErP/SdOjp0y
	SNCVOfVFwAid9UbkZd6CDIRGg0rrJENCyZ8XDz27CCnxhPPe4RSF5XlqnQb3qKp5
	I/NwdQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyeaan5f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Fri, 18 Dec 2026 17:49:36 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38a489564e1so2300348eec.0
        for <linux-crypto@vger.kernel.org>; Fri, 18 Dec 2026 09:49:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797616176; x=1798220976; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fhVgVsSd8YclfiAY3sdQsN3Ae7ZLyqMJQJJp64heCR8=;
        b=TYCXuc9kfYC46JlXtJwWUxqJBAQmWthzIAXYVFQUQ3R/1+mACvoxm15QSEXFx5RGW6
         qgsAVPNSVldm3PUwn5SKG9AKevTvXSASuEl4TP5xkKDSIluNU52o472cy2r0csjTY/Zb
         wyvejg2JhFJpydxkYDfhyqtiYOyPCUuLriDkSYs6qFxCPEf1UGUPq6iqDAnqRQGsSS9T
         3sexFP6aO+t+4WdRAnBExTYOap7H3zI84vUEYD6J/TLpR/bLx4ZUxXcwoAgigyUWhJ/7
         SJSL4IEBjszMu0WgyUArAfc1rIOJarefr1a+TwFBv602yRy8jbvahGfB4qkZ1WRFRqjm
         v/4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616176; x=1798220976;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fhVgVsSd8YclfiAY3sdQsN3Ae7ZLyqMJQJJp64heCR8=;
        b=rJJurcWBUWZvp5BDDqGXdWBlHK+hHNPC/U2cCIiOy3H/Hl7Ukzi5EQxfuBeiK+1XCt
         OnAkm+MqgIQxAWMNH79OV/5QRPbODL/eltvIA95fQmx+7SwUOXXcp8TaHZGjembZ8smI
         hqniYT7Y6iigjpTawJlBJsCqrM99NJyay/TMVpheAtfS9RrSa+LEiyExvAYGuASpdVzP
         h0p1ncxAMQVIW5/nRhDiII5CSipPtELtokf+aGhkTnL1v6wZLhGsJCeYN3KmFMGqK9mz
         pJjhHomH2kgoe1VOwqZOfp/MfQa1n5wOr95WlOx8RKQOKy8CMz96KkKZc3xFhRhpWCXl
         vU9g==
X-Forwarded-Encrypted: i=1; AL+hErF8TN97he9qMDjuFDr9Lw8365U+4RvoFx0HtGVZiBlQokFjf++TDbTD93LebykLv1DTxZaJgRowLH7WrVY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWm2sE2DNTmlFpKwZnejM1L8teRaIspDKMXuyG6rGbtq/TbLFc
	GTdyyegMHPG3ZXdGZ9IbRQJzIFiuW801tbX2red86Te2+9tNLhdXJ0hJkczhI2nHVDrw/QPpuGL
	y11lElikiBxq9m/9csN1yJz1IFOskmcPOs8/i0vGh6fp295VEbRfeUhfFdTjgVw1PYbQ=
X-Gm-Gg: AZFdTZc3RIsHXbSecjWMREZL5A0ulsGnreoc5/k7zSmyMJrclLm9hk9dGpAy42XpJcj
	TMwMYu3vCXVj6zyBjE5wv5L72innYjxj0MbNnmVDRoQTHlF2mBwuUZc2DQ5KcUwiKdr5ayef8Gm
	06gK9NIzh69Yeiht7k5jhacJVazQmOaeOI+1RtBTDhj1H8molVx6WVHaud73giwrfY95BQdwDrr
	Wjr2m1G3DG7cqe2WPuxRjpqVelBF/qk6aKkzrWxuTBG9meqMrJ+thRv62WANN7Ja4BHKWpXRmLZ
	GuIDMoRpqIiTZqIpVkC0dN6yu0CFJAB4tZJkXweZbpTiCVirkGLD7/EJR8++OJ3Hs1mDJlQO+US
	It9V5Sr73Pih29PjNG63mFHembkkkp7gxSo7v0HmWyEGDGFynqVKTS4+ldIFq/xCGnbPUMRtobQ
	0BDII+TGKzTDeRp/j5EIp4MIE3+v3mtMJ+KA==
X-Received: by 2002:a05:7301:4b15:b0:386:a3fe:44de with SMTP id 5a478bee46e88-38a72650d55mr8010664eec.28.1797616175946;
        Fri, 18 Dec 2026 09:49:35 -0800 (PST)
X-Received: by 2002:a05:7301:4b15:b0:386:a3fe:44de with SMTP id 5a478bee46e88-38a72650d55mr8010598eec.28.1797616175314;
        Fri, 18 Dec 2026 09:49:35 -0800 (PST)
Received: from [10.226.59.182] (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7f6csm33340719eec.10.2026.12.18.09.49.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 09:49:34 -0800 (PST)
Message-ID: <1f462fa9-4afa-4279-a9ed-3fbcfc1fe54f@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:49:32 -0700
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
Subject: Re: [PATCH v4 3/7] PCI: Pass state restoration result to reset_done()
 callbacks
To: Richard Cheng <icheng@nvidia.com>, bhelgaas@google.com, dave@stgolabs.net,
        jic23@kernel.org, dave.jiang@intel.com, alison.schofield@intel.com,
        vishal.l.verma@intel.com, djbw@kernel.org,
        karol.wachowski@linux.intel.com, andrzej.kacprowski@linux.intel.com,
        ogabbay@kernel.org, yangxingui@huawei.com,
        James.Bottomley@HansenPartnership.com, mkp@kernel.org
Cc: iweiny@kernel.org, ming.li@zohomail.com, carl.vanderlip@oss.qualcomm.com,
        linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-cxl@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-arm-msm@vger.kernel.org, mhi@lists.linux.dev,
        linux-crypto@vger.kernel.org, qat-linux@intel.com,
        dmaengine@vger.kernel.org, linux-media@vger.kernel.org,
        netdev@vger.kernel.org, intel-wired-lan@lists.osuosl.org,
        linux-wireless@vger.kernel.org, linux-nvme@lists.infradead.org,
        linux-scsi@vger.kernel.org, linux-staging@lists.linux.dev,
        kvm@vger.kernel.org, virtualization@lists.linux.dev,
        intel-xe@lists.freedesktop.org, newtonl@nvidia.com,
        kristinc@nvidia.com, kaihengf@nvidia.com, kobak@nvidia.com
References: <20261217091617.24097-1-icheng@nvidia.com>
 <20261217091617.24097-4-icheng@nvidia.com>
Content-Language: en-US
From: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
In-Reply-To: <20261217091617.24097-4-icheng@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA3MCBTYWx0ZWRfX3bxaqBKkYq8a
 SDrVt1Sx8E4qVEpexoIU0JGSeqVPqZL9K1veYdiot+YTORXkBFEptO1JWyRCUZPjWMO/MsGY/0U
 3DsKX9gCu+/EpHHEE/okXFbie/XFROCxQEj2tXpSXnM7SSohARviCxk9DzRKnPfo2EADPszmS6s
 Tnv7XrHrJ7oDNGPB7iwPskp0axtUecyDgYJrPkFjJUo6creMtId8BKN52nMsYpQKGXKD+A0U3VS
 s8w6KAFvs2UtqyWEuMo+rJw8Y+XLMg5DmUl+KsfONK3EHoxLJTR9MNzZT+0RbzQRmn8xBYkPCRu
 ErObGbEcdUDPOGgga5zBcd8k8u8e9nQWncGjczIdM1Imn8GNGsnViZLY/vdOWTfRYqlxZRuBHmo
 NrCzoUa1tpX+Vf/ZomHrndrtLav5jtpJ5BxcliyzSBE/tYC3giI/BBU2aWQGwYJQPSY5hJnWCAg
 P2cRq9dNU9vU6I/czzg==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b257230 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=Gq4w8IQdo50gm2Gex1QA:9 a=QEXdDO2ut3YA:10 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: eIzbT_Hv0n8SAhEzswz9WWVBcos4lCcw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA3MCBTYWx0ZWRfX9w4yzRhIgUIy
 kqGsYf1FfoKCFUuH2z+KYYMXALdwdDyp2oXYOM/tD01swm+W8elARJF1ZVNnWj9Pk7GqHkYXqiY
 2Ype7SBjo7Th0iiHtSPP+MFFH2NL6uQ=
X-Proofpoint-GUID: eIzbT_Hv0n8SAhEzswz9WWVBcos4lCcw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1011 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180070

On 12/17/2026 2:16 AM, Richard Cheng wrote:
> diff --git a/include/linux/pci.h b/include/linux/pci.h
> index f4c86ac3dcfa..782e776fcc89 100644
> --- a/include/linux/pci.h
> +++ b/include/linux/pci.h
> @@ -964,7 +964,7 @@ struct pci_error_handlers {
>   
>   	/* PCI function reset prepare or completed */
>   	void (*reset_prepare)(struct pci_dev *dev);
> -	void (*reset_done)(struct pci_dev *dev);
> +	void (*reset_done)(struct pci_dev *dev, int restore_status);

This needs documentation.  As a consumer of this API in a driver, it is 
unclear to me what restore_status is supposed to be.  What values are 
valid?  What should I do with those values?

The error_detected API has an enum for the parameter, and the enum 
values are described.

 From the changes to qaic, it kind of looks like maybe restore_status is 
a bool, but you've defined it as an int.

Not only should the documentation be here, in code, but I think 
corresponding updates to pci-error-recovery in Documentation are also 
warranted.

I don't think I can properly evaluate the changes you've proposed to the 
driver I maintain without additional information.

-Jeff


