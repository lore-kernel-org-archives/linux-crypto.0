Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584047;
	b=AFxOrEgpdrvEC2HESKkrMn+CUI3IdYgCILUpFm+rJxoVQfS5FieaQj5Sgyythj0koGXP
	 fDberZV8sO9o4MGZ6Xtq5O+cjUeA8nIJY71Dd8kXdc+fB4JjJqZB8qUQFlN4w3KCEVi61
	 H6UrCcaNGEaJ3OhbTpFiOqLlnl+nbnZTlvOVnMUP5g1u2aXsHQf1PsOck7+Th/Kqh1OSq
	 9yR1bQaIT5rQY1XW1pj1oiDO0PABzqrQBjbNSiu0Ufby6hQ3X0q65Tl5myZx4nM7DuMS7
	 /Xt8J17AnZffuQXWKNvM+RoAYhCwFHe12LATp7wTIp92uUS4p1mEruSqn22YbCHA7SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584047;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=MMPagUgD/4EnSU5iJvD4k6cZvb9uR20xdyDydP3XsOM=;
	b=1611YnvRCt8w47suazijRW/pyHZUa22p0WPyR0gC8Gpo4Vb8hGyomi+ZhvEcvfRs+lmq
	 9yFUbMKEQZGdGIBXqtxBlz5Cbi56xUBhFn5ZeH+HIWV+ZEr5eTjCrtb9NVXsJGkB892GR
	 QhkT1MUCVi11Hlhud49Wmk8ypirLarqMHIrwsQd+tuMCyh9x2BD32qybJROJbvYMVrRLJ
	 /bIIVr7h9HBrEOaNWVfCvbzplP6sXXzXrHjrlvMMnYZ4B4fzzf8F2zHM4CRL4t2nGSC2y
	 n5EoS4RSY/M/gRhKxOxZ8QZnRgt+TQ/9tvxBEBGECjlwx7d4gvOzmHmbI75lGWKfVvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YRPg4E1p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2556606A32F;
	Fri, 18 Dec 2026 08:54:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YRPg4E1p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B4C51F000DA;
	Fri, 18 Dec 2026 08:54:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797584046;
	bh=MMPagUgD/4EnSU5iJvD4k6cZvb9uR20xdyDydP3XsOM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YRPg4E1pVi6xDilcgDNx3/nvjzpPIj1m0O3yx1ZGTY/hLTcPwD8clXGU5yIfJQ77a
	 4/3hCOMMk+CDCcpmKjJITNz5VSbD9o59zFbiPheIdOICzTKYam6bWcsjvW81lEYRFt
	 rHSsSOY801IO6IcWxSzHpv1ggIxRwoP7m2maHsBxXy3Hav+8ZHrNjCORT8owEXw/9L
	 UKDaaD48641aIaMAUfFnHc1ifka412Z8CzqpqT/9SOBiDWMV14qsoZX2+UL8zAvYhi
	 cLbR31ZcfRgVBsQLANc/Ei/r7gUiJPyeTx8nhzwIWYmAORHjbnbG2/uaQmffVpI8hR
	 pDa5nIL7QoAYw==
Date: Fri, 18 Dec 2026 09:54:03 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Herbert Xu <herbert@gondor.apana.org.au>, 
	Lukasz Luba <lukasz.luba@arm.com>, linux-phy@lists.infradead.org, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
	Viresh Kumar <viresh.kumar@linaro.org>, Frank Li <Frank.Li@kernel.org>, linux-pm@vger.kernel.org, 
	Georgi Djakov <djakov@kernel.org>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
	Radu Rendec <radu@rendec.net>, Zhang Rui <rui.zhang@intel.com>, Will Deacon <will@kernel.org>, 
	linux-crypto@vger.kernel.org, Vinod Koul <vkoul@kernel.org>, 
	"David S. Miller" <davem@davemloft.net>, Robert Marko <robimarko@gmail.com>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, linux-usb@vger.kernel.org, 
	"Rafael J. Wysocki" <rafael@kernel.org>, dmaengine@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Amit Kucheria <amitk@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Ulf Hansson <ulfh@kernel.org>, 
	Srinivas Kandagatla <srini@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	linux-arm-kernel@lists.infradead.org, Manivannan Sadhasivam <mani@kernel.org>, 
	Bartosz Golaszewski <brgl@kernel.org>, Thara Gopinath <thara.gopinath@gmail.com>, 
	Conor Dooley <conor+dt@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
	Wesley Cheng <quic_wcheng@quicinc.com>, linux-mmc@vger.kernel.org, iommu@lists.linux.dev, 
	Konrad Dybcio <konradybcio@kernel.org>, Jassi Brar <jassisinghbrar@gmail.com>, 
	linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	Guru Das Srinagesh <linux@gurudas.dev>, devicetree@vger.kernel.org, 
	Bjorn Andersson <andersson@kernel.org>
Subject: Re: [PATCH v2 17/22] dt-bindings: crypto: qcom-qce: Document the
 Camano crypto engine
Message-ID: <20261218-sincere-tan-goose-ba1031@quoll>
References: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
 <20261214-sm7550-soc-id-v1-v2-17-05cf157bf454@inferno0230.in>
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
In-Reply-To: <20261214-sm7550-soc-id-v1-v2-17-05cf157bf454@inferno0230.in>


On Mon, 14 Dec 2026 11:06:35 +0000, Aditya Choudhury wrote:
> Document the crypto engine on the Camano platform.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---
>  Documentation/devicetree/bindings/crypto/qcom-qce.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




