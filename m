Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797928254;
	b=lfC4+GDB6KCaxSLvH/FcYk4s7TLWx1dZj1LiGIl5QZp53yE+n3xpP4lhjwCZVIV0K7nQ
	 sVHdsp9VgYJL4TZJeTchOruFrLZTDMsDOZ8X/7o0Kytc0wEic783qHooAM/DNDffpkLp6
	 XftZMjd48PQYCn6gBqsPg5xENBiAcHxWcG6OXPqTIib5IX7pJeVQKuS2vIEfoXgaC41WW
	 OzrqGMgoKjuRPkMBSKcEO4sDhhjAbfnlwdhkMXG7jR7j0nQ7lIc8x3772GZ1F9lRC8ydE
	 iDjEewTFDmFqYYx7hCGD+gg96qKJO69zJPhlegcw8sAw8WrWuNAnhrKw/0VJ1O4Gkig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928254;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=jN0vc/UoMzi74yiPOn2LdnLgNskUZBIJrlaD1/RlIaY=;
	b=PEAkCHPJnN3MXJCXMbEz8RdRU+IxExwTE8vo8gqUPZDeYwJD3hffnmhM8BYrSlG5hvRx
	 DjQ4xWS8Lf9g6Vpn6PR+fNVA9HsdbYuWiS9jkO8eUQATxKLZHyVYL/ECL2BLqGWZYTWGT
	 8B4rfg9yGiQwiuMXDBH3eLvDrjW9A3/RiOF7eMNl0gBYVFmQo0gko7raQTXXp5EX4CNkl
	 DQXWP7+OeRfQFbZkKZDXPPhP7SqRb1io+46miX9PmVBrZxA4UF7COJbMsZNhd7e8R80PZ
	 vhowGt5fo6QFO4ty/0JBAs8mNFAPvmT0yeI25sS2aqoCYpTgb+RJIpl4hH4fQnqeLlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gRuDECPK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8434606A33E;
	Tue, 22 Dec 2026 08:30:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gRuDECPK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64D961F000DD;
	Tue, 22 Dec 2026 08:30:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797928254;
	bh=jN0vc/UoMzi74yiPOn2LdnLgNskUZBIJrlaD1/RlIaY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gRuDECPK6N8szZI4CwPM1Y8Raza7xcVZG4Cuihc0m4UKhg+W2p/4OqN4Z0br9Tz1q
	 xjpcz8/1+Uchv9oXfouvx906nIbXeEOEpQFf0ekuzfN2bbK90oa+SXGk1ET4c4gjb5
	 jNEDL7yIjZV5IR8HW7OOnH77zS0RSNpJW3KMfzVGgo7jmCofPmw4FQ4Ac4ZGOULATD
	 Nk+cdISAISx3cWRBej2nke0+FtFWdHjDuJWnrzYiPqVVmsCQWY2lKrxfyGJ2s7agCJ
	 G9xzIPbCK4DRk8qYKj0KdO3GlJWLzcutGEHSGi84WGh11wL1xcWmYuRUisPgdlEJkI
	 25B0rbTdnfpAQ==
Date: Tue, 22 Dec 2026 09:30:51 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Robin Murphy <robin.murphy@arm.com>, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-crypto@vger.kernel.org, linux-pm@vger.kernel.org, 
	Vinod Koul <vkoul@kernel.org>, "David S. Miller" <davem@davemloft.net>, 
	Guru Das Srinagesh <linux@gurudas.dev>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Radu Rendec <radu@rendec.net>, 
	Viresh Kumar <viresh.kumar@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Lukasz Luba <lukasz.luba@arm.com>, Robert Marko <robimarko@gmail.com>, 
	Frank Li <Frank.Li@kernel.org>, Amit Kucheria <amitk@kernel.org>, 
	"Joerg Roedel (AMD)" <joro@8bytes.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	linux-mmc@vger.kernel.org, dmaengine@vger.kernel.org, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, iommu@lists.linux.dev, linux-phy@lists.infradead.org, 
	Srinivas Kandagatla <srini@kernel.org>, Zhang Rui <rui.zhang@intel.com>, Ulf Hansson <ulfh@kernel.org>, 
	Jassi Brar <jassisinghbrar@gmail.com>, linux-arm-kernel@lists.infradead.org, 
	Bjorn Andersson <andersson@kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	Bartosz Golaszewski <brgl@kernel.org>, Georgi Djakov <djakov@kernel.org>, linux-arm-msm@vger.kernel.org, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Wesley Cheng <quic_wcheng@quicinc.com>, 
	Will Deacon <will@kernel.org>, Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	Thara Gopinath <thara.gopinath@gmail.com>, Konrad Dybcio <konradybcio@kernel.org>, 
	Rob Herring <robh@kernel.org>, Thomas Gleixner <tglx@kernel.org>, linux-usb@vger.kernel.org, 
	Herbert Xu <herbert@gondor.apana.org.au>, Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH v4 03/21] dt-bindings: phy: qcom,sc8280xp-qmp-ufs-phy:
 document the Camano QMP UFS PHY
Message-ID: <20261222-ruby-labrador-of-admiration-f7d233@quoll>
References: <20261222-sm7550-soc-id-v1-v4-0-69333fbc3230@inferno0230.in>
 <20261222-sm7550-soc-id-v1-v4-3-69333fbc3230@inferno0230.in>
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
In-Reply-To: <20261222-sm7550-soc-id-v1-v4-3-69333fbc3230@inferno0230.in>


On Tue, 22 Dec 2026 03:58:03 +0000, Aditya Choudhury wrote:
> Document the QMP UFS PHY on the Camano SoC. It is fully compatible with
> the PHY implemented in Milos, so use the Milos compatible as fallback.
> 
> Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---
>  Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml | 4 ++++
>  1 file changed, 4 insertions(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




