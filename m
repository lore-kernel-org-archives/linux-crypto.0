Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337980;
	b=C9eLxoPHPrG5Qv6lha5eMSUEALc0fTy9eARI27BvELBiwPhTvoqqbgTDAb6ySuTqFhyx
	 55d2J3eY98wAaEuU34q3EnmF984EV57PXyw7yfuMBRn6SrYYbypRxCmbyY00ATRnc1l7F
	 aHUSuEcpjgc6hS6UJozwNCU+jj5I4gKUqRZZa7mR4tK3tTAeB58S7x9nt06ZUj7pkrVIO
	 uAXfeFUIQVLhRywzMK8yjVXk7lM0fJE7hoMDyeAGfQA6wJ6Sq+LjU9ALvobo6jufiKITm
	 ngJ2R2bbCCkZZbjmpv67GC/gsoD8OEVLogYZ8EfO3aFNkamIeHXV+67YfZR4zyuhPFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337980;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+O8fHpVASKETdW7FIUqRngjLgFYD6K/LjrtATzwU24g=;
	b=uBlAHEeCZv6TBGc8r56igI3l04qI5wM2S07547BD6Cq2ZweE6zVf9ammoEahLNR84Xv3
	 xpnKG1TO53Q94CeDONInMmNQNgh8H2YRyQ8zbbHZ4iPq6WPMbI9oT+RXMBs/c4RXABri1
	 vp/y4oKtMFVs00Ojv8pskQiPVBoC3uvmUzVhLtcGSn6X8E/5OM8Dtd7f09ifIGi0J4q5j
	 v8tpu+JKp/+fQNMzmG0I58+UcuIlwBVqCfFo2g0ni6ow4J5b4KlxYxzMYcHfYBfXMGQgM
	 BG82qF5fuvoou9b63SiOD/OjiMB4Z4M/ItZtyAzuMGLmnmN/sV+kK0qw3mWnGHGYvMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="H23YTIR/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MQT3Q0Tq;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 789F0606A31D
	for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 12:32:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 789F0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H23YTIR/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MQT3Q0Tq
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF8vtpW2170139
	for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 12:32:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=+O8fHpVASKETdW7FIUqRngjL
	gFYD6K/LjrtATzwU24g=; b=H23YTIR/AzLel2hHTrmIpVEs9HGo+FPlnJv5cWip
	mg5Xia53RBFGIR23sdYDzhGnATdZT/XB9ThQ/6w+tOTwX81ALtSjzrA0tWls7s7n
	gDArSF6JwlrguP8jY3bWzeI6WuYz8L0oNI/aT/IezKDcpe1LA11DatR0ZElOMk5D
	2q4WkWKejUfTz0nPIExw7CBglQsmAbW8zuJ89lzZaey0QhDxNQGEGUXueCv+eWlC
	CDB17qAzSsNTkXiMkS3GBF8axsbhau7ycapFcGKnXdlkCdow/FrBHwQwSsrODp14
	ImguY1q1XtbDPjE7uamZqVmHebvrkRv6CgKLSIU3Ewnspg==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvjaadss-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 12:32:58 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-98a829c43f3so57094241.1
        for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 04:32:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797337978; x=1797942778; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+O8fHpVASKETdW7FIUqRngjLgFYD6K/LjrtATzwU24g=;
        b=MQT3Q0TqGqypxYEdXjUWXyzHTjNp6mCveDgkMEpjI7vMWzY7xrO2yss+nX/yshviMe
         RrnMRc8oTtAlKfOFm2vAd2lM4Q6D2Czcz/4tSFsvhYi7NLSaM8GWKjluOo16JJIWCZVN
         /flif5UvGw7lrb8YPLq7Wrj8kPLoC7s5TEpnzTryyrp6LkQyKbYBEzYng2omW77uK7sF
         kJul2+tyHTpZN3Mr9n+pFHN4VJSs5Fg+nP2+ZAYqTFfW/J7XiKmOmtjm65ODrpW3IU1r
         Qs/CkB8IQS1jSDmn+gq2KSixNvxrW6J9+UuUG3mtr5QnCRsO9oLZ590m+ozSiyUpQ3w2
         8PHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797337978; x=1797942778;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+O8fHpVASKETdW7FIUqRngjLgFYD6K/LjrtATzwU24g=;
        b=eZQ+2tP0VTq5VpMdN+e5lse5jY9P5IpSotdg6Ka5J7HCAS8wp7hxfJJrOWE8YD4KNK
         UGUeejh+9teZu/eKzTSWeRfsc/EjM/vLyMKb5t6WxY0iI2XEZgZ9aMX1kv0DPTh41/Yh
         0XMnrle2WmYseYfSggcAaIKvUlDt05XdD6nJq2KqzHSEJXvyJyTEzaV4sPlVXTP1Mt1m
         Adlx9TC1HISbCBBgQ87TgoDLYw/hUc4uHLNknAM45RsosoFzAag+y0Yc+aNWjVRxFiox
         6m9av6S1Yrg04sprKtMTMNpORm6DJHtgs6EXTJUxLpdtF01tCWaMG7E4ETEjRc1ydTlU
         LIhw==
X-Forwarded-Encrypted: i=1; AL+hErF3/v1lsWZIjWn8JEBdY0/qeXmPi5gx7hj0C/hR7Xqlk4VphCSbbTwNdqiVXqmJ/cZHlf19DxY6nekt6DU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYvmzeHFOhCmwactMNJJepMi4lVWhtM3jvFc2vJO6VFeqZWh4z
	VTzr3j+GLeZ3I9Oi3dRkPRv1DXP4z8+W73x8dCYF32kHjiuEaFvPmaefCbacQHXOy2gdoMdgY/2
	I2I5c1S875TCR1KwLxsGqA6vj5fMbokkOEgMzYNmCLj+7lB/KlTHOOM/0PKW8nh83lSE=
X-Gm-Gg: AZFdTZdJohLALf37jpyW3AJfAV+MYWpDAwQvkG4alHqZKSBVUdWWLmt/2ifNV9XPLeS
	99oK0j4teN+RcCtoVRunS5uFYGZfvHVwJ0LGDjR5juoY/62yFThv7ySJYD7we4nz8Roj4I8POsL
	1OWT93kouMIrHj4cRSa9VSZgW3JqFoUVGRuUDXpYJgctVC5WER9eBndiQyYHrnbVA+gU2hWJOxS
	V5zgk0iv6tgQqcOXFcEpc2lJHRdn/D9QjYyjvQcFgQ5+ZvnIWJGRinobj4EMgsQgtyywU9ugNIU
	fxVbnMRyiLyyDwD1EKfw+J0CceCzNS+jNM1q4OfEXl3t9vQPgAf6nzkQgZj7k4/KJ6PG7o9vhwB
	JxA08UPAU1jmKUi8/U1xfZx8guRfSJ+6HGNUENDxxSIqCh6wWUplVYfCmQOEuTaStn2M3YeU/Eg
	==
X-Received: by 2002:a05:6102:578c:b0:7cc:95ed:3147 with SMTP id ada2fe7eead31-7db8e181b37mr4454345137.34.1797337977777;
        Tue, 15 Dec 2026 04:32:57 -0800 (PST)
X-Received: by 2002:a05:6102:578c:b0:7cc:95ed:3147 with SMTP id ada2fe7eead31-7db8e181b37mr4454323137.34.1797337977181;
        Tue, 15 Dec 2026 04:32:57 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e8f5815sm3299426f8f.24.2026.12.15.04.32.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:32:56 -0800 (PST)
Date: Tue, 15 Dec 2026 14:32:54 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Jassi Brar <jassisinghbrar@gmail.com>,
        Srinivas Kandagatla <srini@kernel.org>,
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
        Krzysztof Kozlowski <krzk@kernel.org>,
        Georgi Djakov <djakov@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        linux-pm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-usb@vger.kernel.org, dmaengine@vger.kernel.org,
        linux-mmc@vger.kernel.org
Subject: Re: [PATCH v2 01/22] soc: qcom: socinfo: Add SoC ID for SM7550
Message-ID: <gknv6okhmi5cxkaghinwfzbqhhp3q4zob6vxjskm23c2qgutpl@3d3zn5uksqau>
References: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
 <20261214-sm7550-soc-id-v1-v2-1-05cf157bf454@inferno0230.in>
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
In-Reply-To: <20261214-sm7550-soc-id-v1-v2-1-05cf157bf454@inferno0230.in>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfXxk/NxtJI1Zge
 v+YDNZ4Z59/7i2T1vKsz1Ly/f8lmtxvTlyu94VXIXHFbzRz/yqVolkQz9NOBTz81qfm+fM+5C1n
 bFQ5Hhgp48m9zCSqsr86ZzyqfsOAKNU=
X-Proofpoint-GUID: dq0T6xk1dA2YU8uPZhCA5Z2TsSt63lLs
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX3ykYoHFYYRh3
 cYTk5R94GDTEyFPU+XO50vdn2sjy8aETQ8SHVqQXjD+8cbZGbnoPOQcWTboHkywS8hUIlf5gXoM
 fYgjYO+Lc2HMod4F0nA/h2PybsQUNSS+/f0A154SpuGJhSKvtQW07sQsQHMHoFgvuGe6+PKPv4P
 3AQcRkG4US2LLrOtXfd1r/UJ7WbLNmq5BUn3IjXf1xDOkK68UYAlXw3vClb0JWsSocuCVBL2hhn
 rviynn2AwaL7ulyVwd7MUZQjG3AATgjF0dFB8NJRpEQ2UqUa/Oc87Tg8MCrGAxr7bgHUiMQSC4p
 feIz3D9JEeZovsUjaCI7w6wQwOHvYLpBwtIDfG7y3Gi956reoCNc/M1yFhiVZ2pr4LwZ/PxVRl7
 sLezQPmHr9k8sjYy4i5JoELkHU+AKw==
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b21337a cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=e_63XvbMukAsnnsCD6UA:9 a=CjuIK1q_8ugA:10
 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-ORIG-GUID: dq0T6xk1dA2YU8uPZhCA5Z2TsSt63lLs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0 suspectscore=0
 bulkscore=0 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150049

On 26-12-14 11:06:19, Aditya Choudhury wrote:
> Add SoC ID for Qualcomm SM7550 which represents the Camano platform.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
