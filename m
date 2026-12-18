Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583436;
	b=pJo5e2znkVPwcQSJEbzd2n11kiCEiF+Fi3MIYRyjwtKjgKpTvMdxHbBmjp5WmQyloMBS
	 px+eH3BscZR0D2M/Hcfwcb77LlGJqxFhK/j3cGPkHGyceHGnU/qs0Y6PKnA5UY8tfKdQ0
	 T2tolLa0SbBG+jFZ95RpCe0nE2RHXWIF5YtJxuLyKMxTWFmsFu7d5fUvxQc9Vj06JYqL5
	 VsOz4VhaMCACvOae4d5rx+Wnz077Mb+fDnAAhMA+gTBlfU5s68/jiaxmgbdgR4h+UqjVP
	 OgeWT/f6KnC+H1QFtaqfzudVRngbaCqH3+lRilLEPrFioSJOl0XE91YdCFMawqYmL0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583436;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=OprJ69tOWJcy1kSI43hH5MpUH7y5nucT/QVwcSnS4jE=;
	b=0llDWlQlYi+qwi16ztQdjtSXw68HIpNhIhxxioM6eIcenC87AnGQhR3vMyhdt5G/hVc8
	 VeeueKKpxyRw90WqVB976vl+YsLGvN/XsLiZiC8gNUjTqy1EVYN5UL+U3VBACPJjGrEB3
	 OpamPr+lBtqXLvVIOz0ceSD+/NEONT0aZqIC27O8SAFGLs/5XpazXOPQ9Fbjumw3/nLkq
	 IOoZ5Wp9YPLRLK7fDshj4h2sYJvNskHT/Z+CtuEURI9qpCCvdSZoeiUyH+vIYs+i0IMrS
	 lCW1qd4UlZuydSMcWxa3vsNif49MeZcRQB7xbWBMiugJk5yIQFaB3/8JzWtapMK60tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dqmYHHAj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5063606A6B1;
	Fri, 18 Dec 2026 08:43:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dqmYHHAj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 669C31F000E4;
	Fri, 18 Dec 2026 08:43:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797583436;
	bh=OprJ69tOWJcy1kSI43hH5MpUH7y5nucT/QVwcSnS4jE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dqmYHHAjbAgeX3RJwnETsv6Ku9BN4k20YL5JrU4etjSFdt6rxKoCS0NDyBIPxekVe
	 cYMwLrP2OOhPBaUrT+aTFEFF13uZgye2s7plI7rUYPVb7eUMuSh3KE9I3lId7yKeiF
	 SZEVSB/P7p0ThZzh6TugcFAuqkuCivBT5HEPpnUWWtQcI41yJjIH7ixqytM0435Rso
	 B3KIf6T0gFh44e60d9KMFNCtpPE01i+1AGzNTk8vlXD058b0q11FVi72t91zKjnR+A
	 20ThRoyGcM29JRGTZAGfHtXQUyeuYuWpc64TA1lbAoWou1qWhR79LTlJK5Oh+ZdJRQ
	 mBL6tb+MDTdCg==
Date: Fri, 18 Dec 2026 09:43:53 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Robin Murphy <robin.murphy@arm.com>, Lukasz Luba <lukasz.luba@arm.com>, 
	linux-arm-kernel@lists.infradead.org, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	Georgi Djakov <djakov@kernel.org>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
	linux-usb@vger.kernel.org, Frank Li <Frank.Li@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Radu Rendec <radu@rendec.net>, linux-phy@lists.infradead.org, 
	Konrad Dybcio <konradybcio@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
	Guru Das Srinagesh <linux@gurudas.dev>, Thara Gopinath <thara.gopinath@gmail.com>, 
	Abel Vesa <abelvesa@kernel.org>, Wesley Cheng <quic_wcheng@quicinc.com>, 
	Bjorn Andersson <andersson@kernel.org>, Will Deacon <will@kernel.org>, 
	"David S. Miller" <davem@davemloft.net>, iommu@lists.linux.dev, Viresh Kumar <viresh.kumar@linaro.org>, 
	linux-crypto@vger.kernel.org, dmaengine@vger.kernel.org, Amit Kucheria <amitk@kernel.org>, 
	linux-mmc@vger.kernel.org, Herbert Xu <herbert@gondor.apana.org.au>, 
	Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>, linux-kernel@vger.kernel.org, 
	Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Jassi Brar <jassisinghbrar@gmail.com>, 
	Zhang Rui <rui.zhang@intel.com>, linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
	Bartosz Golaszewski <brgl@kernel.org>, linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH v2 13/22] dt-bindings: cpufreq: qcom-hw: document Camano
 CPUFREQ Hardware
Message-ID: <20261218-purple-finch-of-opportunity-6becf8@quoll>
References: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
 <20261214-sm7550-soc-id-v1-v2-13-05cf157bf454@inferno0230.in>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261214-sm7550-soc-id-v1-v2-13-05cf157bf454@inferno0230.in>


On Mon, 14 Dec 2026 11:06:31 +0000, Aditya Choudhury wrote:
> Document the CPUFREQ Hardware on the Camano SoC.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---
>  Documentation/devicetree/bindings/cpufreq/cpufreq-qcom-hw.yaml | 2 ++
>  1 file changed, 2 insertions(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




