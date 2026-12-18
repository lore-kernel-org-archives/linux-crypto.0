Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599209;
	b=bFRok26L6rrIVK018PrDbYGDy9Idj7mcWjTh3Rxv+gJRjgNbxXr5neSPsGdLwfBln8ok
	 aO9UU1Uvset6fw5i1HO58nJ3CX1BJVLUwjT0W6WxehZU0L+BG96GkYZw7Y26uv3U3mFhN
	 DHkdkrFb2SMhtzfAeus5IpVOUBaMmi21F5l/r8D9eGelSYVgHSe34ZY+QcN8nyUeOrUfI
	 CtxrwqLf65HQ5d6jC4HVNWN9EL6NyWdvuKMqwOPysjixtJLt7l8ID5OeiKsnvEXk5xNf2
	 INBjtx/siSvtTpDLKxuYIb5FjPigoGPgl9kL9VxAC6yc8RcvpjUtzi16lwZJFvUWS4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599209;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=kw7nJFSbsx0T3vTeQ8wALtPsKDppxLg4Q4fVRNvR+fQ=;
	b=awwlXJyIX1Wy4yHm6BKYU+jwyl3yUWpd8zGA0hLHnU3/nPjbmOTbDEzW/rJamHA3viA/
	 jjX9DYx+wyJDZp3Q5GylIBaufAImkmiEfygWhXOWqdHQWnwpvEc65JkRiIgbKGDUv7hbD
	 0l0j92hooz9nGHt6Zgk04Egd+jVdg8oYBPF1LPSaOKYTYiL0wS/SZuXKDnRl8p/VqSeyn
	 wnnK111ep4+VCPulaNvZATBF39arr1DMja9zU7LKOEXNu75NzU4BcbPk/O+RKchtpfxHb
	 PyJOn3+pemTvRWRsANW564nqpUGmXLQzMP0wRKneqp+7zj9h+7R+sPPYlsr0LO8BsIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="LqkX/wkp";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id AF7ED606A697;
	Fri, 18 Dec 2026 13:06:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LqkX/wkp
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 13F6A1F000DE;
	Fri, 18 Dec 2026 13:06:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797599209;
	bh=kw7nJFSbsx0T3vTeQ8wALtPsKDppxLg4Q4fVRNvR+fQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LqkX/wkpZ/W3Tdc2QGs8cESSi8jVDq4VlzZndwVyCjZvrnUITdQRgkDDRRbPT60vp
	 MQDYLUVTPWBaBgxVzZPGgHZ5sJgFUM0/mXH/bdAM8afNUmcVbPDoTAMIWg2qNSgcZ4
	 /h1Fg/wzc+wTNaaljSMtkhWtkKGvW6+khvap84hy82/P3wcMs4Vh2i4qVHhPJh0P20
	 XRM+ekuJ5UWc//jbVj+hQkYvUyNxqyw9m4uY+WwcNrWqrbrEbgVhncxTAt1FGpAD6E
	 vTMU4TABoztFZkh0b+gJgS4Uk2l81QVDcQne7fWfNejw3BgjNnIOBVxx/K/qDWiO4O
	 jfLNM5Isq++IQ==
Date: Fri, 18 Dec 2026 14:06:45 +0100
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
	linux-mmc@vger.kernel.org, Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v3 07/23] dt-bindings: mailbox: qcom-ipcc: document the
 Camano Inter-Processor Communication Controller
Message-ID: <fr6bl7jtnpgrpevfbovt6ueptruu5crbgp5pmy52lfvtrlxmeb@fa4y4bh3dizg>
References: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
 <20261218-sm7550-soc-id-v1-v3-7-33971f121835@inferno0230.in>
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
In-Reply-To: <20261218-sm7550-soc-id-v1-v3-7-33971f121835@inferno0230.in>

On Fri, Dec 18, 2026 at 12:25:04PM +0000, Aditya Choudhury wrote:
> Document the Inter-Processor Communication Controller on the Camano SoC.
> 
> Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
