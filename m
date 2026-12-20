Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797788171;
	b=M3m/gTTIU4qNV/s9yGtKUXToYrIMm0IcncUY34mOlE6F4N0e1xdYUq8iKXq7KeNEoIed
	 JFv7IM7U5Z9elkEJTwYXC77xq+wJ1fQI1Z28PjnYVK4ehGi0x5bC1oYW/1Xf2pQ8EK1Lb
	 kiTZCOdYW5TscGpcqhm2lxy7ov0eUnv8+Tt8MM42/3GdYWduhY83AwPG2jfQAcKrqldNJ
	 AT4v3Tkz6Kd6wjpxAzBWu7bsjjpmI+JOr8OURAOomdTGhH3QcYilX0L1ZFA5BAvJ7fIg/
	 qZGhRUqdVuJgjR3xfXokGXMIlFCehE5biAGNUZIBqKHFtUeR3A/0/XK8yDgk37yAFAg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797788171;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Zoho-Virus-Status:X-Zoho-AV-Stamp:X-ZohoMailClient;
	bh=wZB2oKWOCJWClHZKIm+Ef3GLCXFwpoagI2iJ0fzAp6A=;
	b=yKgP6Y/o7b9go4HjxD21972kMsMedbzruxrdBeBqNsSoQIqTVVDMmF/InEV95KoT7iFX
	 VVvwGc3ferTIXo6tzdPd127AUQpXKbWd7EWoxOPsryRkbKsmFWKx5uyGbsQArRK9d1n85
	 L4rYzAkV77FK+kkAByt+vMtrHZjWSceJqCPtNZkQNDeeIz5Npmb63maNVtk2GmGltA6zS
	 /MfYWjMVwFr5Q12XkYUqXGSZItQVm2SSMODng+R1oOXzTozTHn19JftPImj6Wmpkyr8my
	 jyGGt5f5ZIRVTv8bQ8G+V2anot4qdmIX9HLDec61rPJrxtTIc3A7W9h8uRzkN2RINXw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=O0S0nvy7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
Received: from sender-of-o51.zoho.in (sender-of-o51.zoho.in [103.117.158.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D71D8606A31A;
	Sun, 20 Dec 2026 17:36:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D71D8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=O0S0nvy7
ARC-Seal: i=1; a=rsa-sha256; t=1797788059; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=PSyImfMwp4tkwpV13N8luFFxLgcnNLBWv6iM0Lj2n+yB7iTcyAjtfu0kfN+55pmBcGPo4sEKPL8ImSkf3/8C6ahy0rM2/lKgrsH3fejqLy366Gq4jxSxPNFZ4bIOnZD7Cm3+6daKw5HHTdmmyNMxCTEKYLnfUJ3x/N+nTjtSjdY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797788059; h=Content-Type:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=wZB2oKWOCJWClHZKIm+Ef3GLCXFwpoagI2iJ0fzAp6A=; 
	b=SZGbCO6RDzIBQ0XlVTeVI6Pqa422+jP6EtpBzUIJ2V11aCSsMYaoeL5P6b+HpdM+Bqca2qTrHlNxs4/gNoDYyus8srP38EsNTwP1SWjiOpBYmGxPUVnIYEugMHLC/pesbn4bnqQS6Rh0CwP2qHmU9fFSp3P5tKdmI4lsM10wt5Q=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=O0S0nvy70JFu5A/UyZ9XSDbmRgf847IgbBEBc56xT7DAYRRfaMM5EccHpCED0+lNeyfyBsebjTmnhn0N8oYzxSQZD4ckf+YnTyUsAiigzoqYnaM4ggi9yMvqUR9CtNuGa2ZFgCZcZtP7m/FSFkSj72qcebOoTvQA9gOqT3COozU=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=wZB2oKWOCJWClHZKIm+Ef3GLCXFwpoagI2iJ0fzAp6A=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797788056371235.60378177604912;
	Sun, 20 Dec 2026 23:04:16 +0530 (IST)
Date: Sun, 20 Dec 2026 17:34:06 +0000
From: Aditya Choudhury <mail@inferno0230.in>
To: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>, Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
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
	Wesley Cheng <quic_wcheng@quicinc.com>,
	Frank Li <Frank.Li@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Georgi Djakov <djakov@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
	linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
	linux-pm@vger.kernel.org, linux-crypto@vger.kernel.org,
	linux-usb@vger.kernel.org, dmaengine@vger.kernel.org,
	linux-mmc@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: Re: [PATCH v3 00/23] arm64: dts: qcom: Add initial support for
 Camano and the OnePlus Nord CE 4
Message-ID: <aygRjl37-fwrckck@inferno0230.in>
References: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
 <82057631-d47a-4d65-bcc3-08049c8b1d3a@gmail.com>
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
In-Reply-To: <82057631-d47a-4d65-bcc3-08049c8b1d3a@gmail.com>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/297.758.65
X-ZohoMailClient: External

On Sun, Dec 20, 2026 at 06:05:56PM +0200, Andrei-Lucian Bogza wrote:
> Hi Aditya,
> 
> I tested v3 on a second SM7550 phone, the Motorola Edge 50 Pro, with a
> board file on top of camano.dtsi (not posted yet) and your clk v2,
> pinctrl v4, rpmhpd, interconnect v2, remoteproc v2 and UFS binding v3
> series, on next-20261210.
> 
> It boots to a full userspace from UFS. GCC, RPMh clocks, TCSR, TLMM, PDC,
> SMMU, IPCC, AOSS, SPMI, SCM, GPI DMA, both BWMONs, cpufreq-hw and both
> TSENS blocks probe, all eight CPUs come up, USB 2.0 works in peripheral
> mode, the four remoteprocs boot, and suspend to RAM with an RTC wake-up
> after 30 s resumes cleanly. I did not test perf, QCE or ICE.
> 
> Tested-by: Andrei-Lucian Bogza <andreilucianbogza@gmail.com> # Motorola Edge 50 Pro
> 
> Two things I ran into on this phone. Neither is a bug on the OnePlus:
> 
> 1. Node labels. The Motorola bootloader applies a Gunyah device tree
>    overlay at boot that targets the labels "firmware" and "arch_timer",
>    and it refuses to start the kernel if they are missing. camano.dtsi
>    has both nodes without a label. Could you add them?
> 
> 	firmware: firmware {
> 	arch_timer: timer {
> 
Nothing in camano.dtsi or the benz dts uses these labels, so I'd
rather not add them to the SoC dtsi. You can add them from your board
file instead, that's what qcs8550-ayntec-common.dtsi does for its
bootloader:

	/* The arch_timer label is unused here, but is required by ABL to apply a dtbo */
	arch_timer: timer { };

>    The overlay also expects the SCM node to be named "qcom_scm"; I keep
>    that part in my board file.
> 
> 2. Reserved memory. The stock Motorola memory map differs from
>    camano.dtsi in three places:
>      - ADSP: 0x2400000 in size on Motorola, 0x2900000 in camano.dtsi
>      - camera: at 0x9e600000 on Motorola, 0xa1b00000 in camano.dtsi
>      - rmtfs: allocated dynamically on Motorola, fixed at 0xd4a80000 in
>        camano.dtsi
>    I override adsp_mem from the board file and that works, so nothing
>    needs to change for me. I mention it because these three look like
>    vendor choices rather than SoC properties.
> 
I took these from the downstream sources OnePlus released [1], and made
a few guesses along the way. I couldn't find a crow devicetree on CLO,
and OnePlus keeps it in a proprietary/ folder, so I guess Qualcomm never
made it public. That means I don't have anything to check these values
against, and your Motorola values are just as valid as the OnePlus ones.

rmtfs isn't in crow-reserved-memory.dtsi at all, downstream just
allocates it at runtime. I used SM8550 as my reference for most of the
bring-up, since kalama and crow share the same code downstream, and
SM8550 gives rmtfs a fixed address instead, so I did the same.

If someone from Qualcomm can share the right ADSP and camera values for
Camano, I'll happily switch to those.

[1] https://github.com/OnePlusOSS/android_kernel_modules_and_devicetree_oneplus_sm7550/blob/4a199997150d767b67508107a2d7490888ceda5e/kernel_platform/qcom/proprietary/devicetree/qcom/crow-reserved-memory.dtsi

> The test setup and this report were prepared with the help of an AI
> coding assistant (Claude); the results are from the device.

Best Regards,
Aditya Choudhury

