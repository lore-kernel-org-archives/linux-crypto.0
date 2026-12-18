Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599194;
	b=sKVixWyO7C5HM2LoSkvsNmNvyie6EKM0v2tsUsJWLb9aDs7USPh3CLryrnZV5FoVpIL1
	 GX3swVodaGuf3q9Rt5ADVGIE/xyDEzzivS7tL33qmOv6AnI8IYZHy3qwYo5QPyeebOprF
	 CZCPjJ2MWI/ihCPiaD0JfdeawApwGx7yse0oLOK4Y0jSlxciVD/6W/W9si4xDhg4382s0
	 8FJYXXE4eemsMay5okh17/VVzE/P8y6sluJUqn6iAwZTvMWE/ijHrZ8cnSrvVBIEvW18b
	 rppnlq9VEDIu4vogsULs5qclANO2jHydNeM/Y9Vtufoe3kkkbDNBUR27Zyae7+jXlWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599194;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ROJOtrqae2L+H0tWdKilCyjWbHYMxGDSl70JDw6S4I4=;
	b=hg9kSZvzlL9SFMkCKNPKi49a00zb7xgsrALBOsM0w2kdivbv52uOiqd7w6xr+YVHkwou
	 H47roqKuzcYsErJlZO4OFUxzVdWSLVcHWTxqSUWcuf/6NRvjIhnu9Y4lEQoxmADWxE8Vo
	 c7R+fFz/ecSabRgOxHHF4EsW05nUFmgAXCePStgXrejjgtU2h4AtHBOe8pDtLG6HYhGkt
	 ZHtLeZXKKV+yy/EGCYxHgYucrt4vQkfXSqHzGdXF+hJQ0nU+RKrSDVRSBg3m3IKqHDF+g
	 CkdArcV27SkCU+IIIPTVfSCxCgGBNvwP2AdDmftt2kM8pqyo5EmZCIj3pgbPRoulqfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="N/xS1TU4";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id DD2A0606A684;
	Fri, 18 Dec 2026 13:06:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N/xS1TU4
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 7F83B1F000E8;
	Fri, 18 Dec 2026 13:06:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797599194;
	bh=ROJOtrqae2L+H0tWdKilCyjWbHYMxGDSl70JDw6S4I4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=N/xS1TU4pWUBLU4EbYqdHwgjs353H2EGAitHLOaZoFse/qL2z3Jp/XC1jw60unlnr
	 GgtgQhDe5VNO0eXrOvlw0BVcOKJ/j+rIRsgD614k0PKEPO5UwT6Is+n2ofKshU5+J0
	 dFTjJNTMCeozvSRIs55ftLP2G4baRGR2Wjo+9yPjiaRedyjt6Kv7cIH2vO2GYnB+X9
	 SbZCit30eLmZTqupBGXluK4zCdPRWsoZqsz8ZGXbXVHpqfzijBrnPp9icQB0rfy3Hl
	 NO9zc2t4a2KpDxq5uSajbmrsDUDzyzNek0LLpVJVQsFrooTdbcndl//DxYyiE6xWWX
	 cJx4yr/jZ3B2w==
Date: Fri, 18 Dec 2026 14:06:31 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
	"Joerg Roedel (AMD)" <joro@8bytes.org>, Jassi Brar <jassisinghbrar@gmail.com>, 
	Srinivas Kandagatla <srini@kernel.org>, Amit Kucheria <amitk@kernel.org>, 
	Thara Gopinath <thara.gopinath@gmail.com>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
	Lukasz Luba <lukasz.luba@arm.com>, Herbert Xu <herbert@gondor.apana.org.au>, 
	"David S. Miller" <davem@davemloft.net>, Robert Marko <robimarko@gmail.com>, 
	Guru Das Srinagesh <linux@gurudas.dev>, Viresh Kumar <viresh.kumar@linaro.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Wesley Cheng <quic_wcheng@quicinc.com>, 
	Frank Li <Frank.Li@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>, 
	Georgi Djakov <djakov@kernel.org>, Ulf Hansson <ulfh@kernel.org>, linux-arm-msm@vger.kernel.org, 
	linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev, linux-pm@vger.kernel.org, 
	linux-crypto@vger.kernel.org, linux-usb@vger.kernel.org, dmaengine@vger.kernel.org, 
	linux-mmc@vger.kernel.org
Subject: Re: [PATCH v3 06/23] dt-bindings: arm-smmu: document the support on
 Camano
Message-ID: <psuo2wrskpnjizpmmcwcs3ksocfpxjteh5obi4e52jzd76hylw@2gumsjbk4ubi>
References: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
 <20261218-sm7550-soc-id-v1-v3-6-33971f121835@inferno0230.in>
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
In-Reply-To: <20261218-sm7550-soc-id-v1-v3-6-33971f121835@inferno0230.in>

On Fri, Dec 18, 2026 at 12:25:03PM +0000, Aditya Choudhury wrote:
> Add the compatible string for the APPS SMMU (MMU-500) present on the
> Qualcomm Camano SoC.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
