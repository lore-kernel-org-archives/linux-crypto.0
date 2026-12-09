Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825867;
	b=KY4SVb0FglKmpYXJji/P61NImUv5KVuN4uk+9TIIZl41fQ0HP8NdwLykgxDCR62H3kew
	 fd2II+nbRUQDtkItXbfWebvLW895mDh92dEn/cCX39fGM35wHHPnOmD7ZoDOhj/iW+FjT
	 9galh2FssPfBITsMO0AHqhELq7qRlxAW20+psUsVBg6x5H7YW2A+e8t+oD3+9z+icqVaF
	 jsj0JkXAPTMO5Qj3uByl9H83V9cXsAd9U4PDBHdC0UvfpMF/Hsn0MoMfAdt/lo41j/ekR
	 rFK3+bxad5jTI9Rtqe6cxSQmeeFewBTPWYSphJx1uf0RsOp66BT6tYbRbg2yimK2e3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825867;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=I0eaJqcY3ubCo/qYO0vy7/ScK6V+VTKfNWd0KrCBbSE=;
	b=M60qBjJ1YUkRUCEtsBd451hUCmKDfvmu0taM7WgmYgfURSRTYSxiNh1qroXXyQLmq/X/
	 Kq7Krf5NnGLWsY4z4Nz2+IKfOggo1CeBgObvBzPRDh53BdDhMUZ37HSmQmxcba96ymdGL
	 d/AKGDAGmeZWaywT3hi3QKT8gCuzTGig5BEaLqv+vff8gg6ruizffoKOja5BhgIlYjjeA
	 tsk+Fp2l34ISokb7J5NTZyCjwcOl5GmUL/+hUY0XJwN1gYTUTsHJ8g632WxYyYJ8QQ+T1
	 Wfk8kS6AJhpCZISx1Oi3FqT+GpX45Pu62mJihKNT0YJjdnMjH/U3k16yjKFh7dm29cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XreYaFUo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PkB45cax;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12BA3606A335
	for <linux-crypto@vger.kernel.org>; Wed,  9 Dec 2026 14:17:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12BA3606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XreYaFUo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PkB45cax
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASpp33088653
	for <linux-crypto@vger.kernel.org>; Wed, 9 Dec 2026 14:17:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	I0eaJqcY3ubCo/qYO0vy7/ScK6V+VTKfNWd0KrCBbSE=; b=XreYaFUoZo2nTUE2
	X6CQhW3Na7l42QQBltiyUlmLJP1lsnfoJyHeGTmkgo4Aw6KPAyNZ5hjJY/cxyL4S
	zSWPo/tvl2DddmRInwBb2ELOTO3N+525GRjTthxlAYKDwm7FE0zu84IPa/VDrh2a
	KDoewPdrwY69BtX+d/vyCvew0WD7L5665nLBHfn32WDV9IvoApIPgSWjJPMV6pFu
	NJVwf9lgi/WakASlyW+lhq0vxyqAl9mw4+mQKyA76mN7nWR5hNqDN0cu6nRsHvi4
	4ke6vv3GWco2v3qR7k5AQy5BLLd+C+y2mbFJE6eeYA80KJJVTDJd00D6VKJMzeUc
	IVkH9w==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf173sy5c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Wed, 09 Dec 2026 14:17:44 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94a39a014daso12311085a.1
        for <linux-crypto@vger.kernel.org>; Wed, 09 Dec 2026 06:17:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796825864; x=1797430664; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I0eaJqcY3ubCo/qYO0vy7/ScK6V+VTKfNWd0KrCBbSE=;
        b=PkB45caxPY+bALIZ3uEALEqWyexUPjg5dkF1zVJZ7DZJE29PJ+EOhBg+QXYEV+CLoM
         XAC9JmjrT7+opjXE27jHZIjUQkxQSymfcA1DyecUz/exyJAwaVgSn8+1+eOABqI4AG8Y
         7pdR3DPVQ98bxqeSmmQOLkaq1B3TLI5hAx/xywYnBI9SwtC/mcxlV3tMbWwmeP0sNfsW
         wHJIiBbiLKVDbXN6A8S2Lr6e+1ZkK/AffEZr6cGSq5wgDNLHnYLcVwaLixg11GblvMe1
         CQWnnABeGj2qd0Pb9dKmS/XVahfK7coVNs4xsZ7x2CAxNoWp48FoWQVS31kHJGn1xf7c
         PzYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825864; x=1797430664;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I0eaJqcY3ubCo/qYO0vy7/ScK6V+VTKfNWd0KrCBbSE=;
        b=RditUmta/evqGjtjBzLfjQYf0yCPbmtGN1q2TQXZcUxs6IeeMCuZZdQEW5so8Cc/eS
         q7Upmgncx/iwmQebWdAEXsxwrJ/RZpAy3sRct8KXi3pZAYBbhsJ+kKdfuQwnSdgozwfS
         XnS2JJ8EjzCcvMdZX/v1+oV8ETzFaqEKiaFS6ED7v3iwj2voRofstg7tbLL2fjlcsB6e
         nFanx5z+0K+MvlYKwLGWMRr0/GURm9O+rVAhYC6LFK6k36oqoWj5vuqMMpOr7iXv7ipr
         cmeNU1dQd7ry16QyoQAx0671FeGzqDRk6MwfPei+9e5Y8Gc06hNHIdNPNVgg+eajig2v
         P+tw==
X-Forwarded-Encrypted: i=1; AL+hErGr1eYkEHGbz4YulVDkL7z7uXEp0ieCc+/gbYWpkGa12Unkh5DjHr4g+HDBGZirfU+ndMh+kdvOrDQvjUQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/plrCg/LVusMj9xYRIxZkc139XFCwhnVyR8LvcJzhZT8lvQF9K
	zz9rIC8Ht7QbTx46t77M0Z1QrRyoUBoJL6qc/r2XZ62UzqC2dinv2fWA974jM9pptAlASgPqQPC
	qCgLLcZFMz7l/vHM+gypv2BYXgOXNmoh84YiSl6zePp71fa0A07NeENLzlbAcXddMNS4=
X-Gm-Gg: AZFdTZf3EPDf4KDzt6r4SgUW+JwoAGAxQo5GdDYu7a6fsTt472Yg18scG/74ZyvKEOb
	0hIOMbrm/j2rcBtz5cRIsA9ReCyXVTUpwg3sK74AtYAbBIPYQLkE7zX2CMK5H7PwrOzUdSq9qN1
	H6Z2OrlvvjUtIcUCFTUNgqw6u+ErZsdBLPua+4pffrRfbfmUTF0PZFIeOJ64tggmqYirLlUFU/O
	7pbhN1SfPWxQ7Qd3aCToIIBeYuOnnSrrzl5Vga5QGv8cqPhyMos7pl9EqJw1otEQKs0NDDBsDqh
	loEjXyYvNRgGoHbz07+O1gOq8Jdp85p78b0GrX2utXN3I+vTOquOZ13IJWSz3zuN4t5ezUiLDwt
	HQUgvEb54iMAL6k9PVTcx9AbXkfMsGbTvKnqxYWcxuIYuWCLigGvuaPoUoc8NHp6FSJQynA==
X-Received: by 2002:a05:620a:a7d5:20b0:949:afe9:5539 with SMTP id af79cd13be357-94ac9346b2bmr213751385a.2.1796825863746;
        Wed, 09 Dec 2026 06:17:43 -0800 (PST)
X-Received: by 2002:a05:620a:a7d5:20b0:949:afe9:5539 with SMTP id af79cd13be357-94ac9346b2bmr213741085a.2.1796825863013;
        Wed, 09 Dec 2026 06:17:43 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66643cb3sm753076a12.19.2026.12.09.06.17.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:17:42 -0800 (PST)
Message-ID: <c582ba72-ba2d-42ff-b490-14307bf7ef9b@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 15:17:37 +0100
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
Subject: Re: [PATCH v4 12/12] arm64: dts: qcom: Add Samsung Galaxy XR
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
References: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
 <20261130-halliday-dts-v4-12-8bd36ef89b74@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130-halliday-dts-v4-12-8bd36ef89b74@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: QkLn5-KNhvh-0lQ3reVkBFGLdz2s1vqg
X-Authority-Analysis: v=2.4 cv=Ut72pOwB c=1 sm=1 tr=0 ts=6b196308 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=G_JuVXCT-qYIM7piWUEA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MyBTYWx0ZWRfX2H9+i1/8EwrB
 YbYNxejWuN/nutpYm83fwhnQ3vGHevWmRAWqA2u2XKaeZcayEvjt98hYS1tGjQWc0HlHZ427Iq/
 jcqF1NNOvv+why2MdYuiVXS6lxSWSnQ=
X-Proofpoint-ORIG-GUID: QkLn5-KNhvh-0lQ3reVkBFGLdz2s1vqg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MyBTYWx0ZWRfXxCNWSBDkfER4
 6l+6xdNo+Hacksxxz3AJZtESIUcw7S+vtuQwYLEZC9Yltu2JyRw1ZszQxyUc29SUPG7bZS3sips
 f8ckVDGCh55wpMY/aFNMMjazmUIueXumpNYFM0bQPwlQYB9ZUOIV+WLCGyi5maUj1Ru7pQKQaiY
 zmf32kdEumLcll4Wk20v4gX5GCm1PEC2DqBNvcBEIkvDNrjrdwKZIe5Wugjo8O/JzdI19blgBEJ
 l2aIZ5hHcRn3V90Sc7kJcxGTZbK6xCHLTISwZRtUo89K4O1zXu+lMuHF1hyh68LDVKQoyIaeVVK
 G+6CUB8PD4wKbvJUwllRTFx+rWuMDQ1/HmObbfPkYOvk4ei0emXY6kklWZE7HgDhwXwir4+wKq3
 MCmYElZnFoXor0X0z3rgAZ3KPEJoSkvlI/GFznEFJfu4yav/2KK29I7Eu22s7D7Ow0OfZ0OaFTg
 0j/Si+fdumG560RNkWQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 bulkscore=0 spamscore=0
 malwarescore=0 adultscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090053

On 11/30/26 2:46 PM, Stanislav Aleksandrov wrote:
> Add the device tree for the Samsung Galaxy XR headset, which is based on
> the Qualcomm Halliday SoC (SXR2250P).
> 
> Supported so far: the PMICs and their regulators, the power and volume
> down keys, USB in high-speed peripheral mode and UFS storage.
> 
> The vendor firmware has separate device trees for rev22 and rev25.
> They differ in hardware that is not described here yet: the display
> panels, their supplies and the DMIC drive strength. So the two .dts
> files only set the compatible for now, and the rest is in
> halliday-samsung-xrvst2.dtsi.
> 
> Tested on a headset with board id 24, which gets rev22. The rev25 one
> is not tested on hardware.
> 
> Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
> ---
> +++ b/arch/arm64/boot/dts/qcom/halliday-samsung-xrvst2-rev22.dts
> @@ -0,0 +1,12 @@
> +// SPDX-License-Identifier: BSD-3-Clause
> +/*
> + * Copyright (c) 2026, Stanislav Aleksandrov <lightofmysoul@gmail.com>
> + */
> +
> +/dts-v1/;
> +
> +#include "halliday-samsung-xrvst2.dtsi"
> +
> +/ {
> +	compatible = "samsung,xrvst2-rev22", "samsung,xrvst2", "qcom,halliday";

In case you need to resend for other reasons, 'model' is usually
kept together with compatible in the ultimate .dts file, as a
convention. Perhaps sticking a "(rev 22)" at the end could be
useful, up to you

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
