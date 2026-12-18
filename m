Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583601;
	b=VY78/FNqaqtPte6AIqm1Op2JlTvxymFR31k5idJO3DIRbn1bkuBKRNBP3UUQuRpmWM66
	 /+5aG8BtnUXVwGvFv5G8zKzUqPKYn/XHSruq+l5M3GdzgrFMPmSZjk5qM4Zy2vRdG9l+d
	 296DpQP1/xxjP8bHjbR6QLAzJ77cLAaNyXHcAO8H+BBpnfJ1MFm1tl7KwdM+ifvjFuWBE
	 8Sh4nixNaLIj9EoFpz1kMO8Nyk6EcsGg0hPJRgTUEOp76CfaJ9rVuAUsadryIDUrZS3ND
	 +hSSNQnRc63f5qxCXMKVaGsjvoVP167TMH4ivuOYe0xabZVKCwIrEAQvZu1KXSdMFaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583601;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=rFE68zGqALHn1n+T+5vzcWOmskGSC5a4Pl4BDL7YSrA=;
	b=zxE7zII9bVFvdBzyNVMgkdPXU7RoUv1nTUGUlxOzXlt+yIEnXUkCb3oEWA+1D5Z4tqET
	 qTu/E6ZeNJiPzVgpViDh6gI7MlZFCEQ0PYCNHnAliV+aXblUfYZ2o+Mmtu0lYTUocS3vF
	 EN9aO4/evGTRVVcFk7VfwoObbOYea5xpIhy9FnasukVgbXN4WN8h2wOwvCEJ1jvunSiWy
	 YJ1FduNGNIbRT6fBbSLdUg/WWYr0X6hoYUQWmamBW4Yx3sVD1CMYzZECxz8AzVwMnjWWE
	 9KpjQQzvuZbcZvQGUMfV0rF1htY1LtGrIyYKapeipHo43Uh0+iR6G7Mh1o3wPnyIARw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bwuZ6h3P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CF8A60A2633;
	Fri, 18 Dec 2026 08:46:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bwuZ6h3P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E70C01F00AF2;
	Fri, 18 Dec 2026 08:46:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797583601;
	bh=rFE68zGqALHn1n+T+5vzcWOmskGSC5a4Pl4BDL7YSrA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bwuZ6h3PdsNUuyBUtfuOC0uX3yFc66gM6ad6QBqBZk52V3hzOe5dzbjapRGGHTjJ6
	 3q2Hi2nTZ7eyXWNpFnmLzJTFBKOU24AxFzP+D1fdpdWhv7Jfz2VNDy+cQcAfo8217l
	 h5NOgg5ovl86hHMpAREEKnxd+ZOdjcQ8NTAMRScTDLCYoeUKO4BH5k/+93XnpTE5wj
	 +8m9QLsDBD58QYOODl5R8YLCzpz/nTrdvxaO2v2F/NYmgljqmPlbB/jfRAnGjfUuCW
	 2drChHpt8yYx5wWd5+sM+bnTk6s6zaZpG5rrwOqf653sIv/xdJRZEYSwzuHJFKtyYt
	 3gvvpp8BhOaRw==
Date: Fri, 18 Dec 2026 09:46:37 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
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
	Frank Li <Frank.Li@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
	Georgi Djakov <djakov@kernel.org>, Ulf Hansson <ulfh@kernel.org>, linux-arm-msm@vger.kernel.org, 
	linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev, linux-pm@vger.kernel.org, 
	linux-crypto@vger.kernel.org, linux-usb@vger.kernel.org, dmaengine@vger.kernel.org, 
	linux-mmc@vger.kernel.org
Subject: Re: [PATCH v2 14/22] dt-bindings: usb: qcom,snps-dwc3: Add Camano
 compatible
Message-ID: <20261218-cobra-of-therapeutic-chivalry-51d71e@quoll>
References: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
 <20261214-sm7550-soc-id-v1-v2-14-05cf157bf454@inferno0230.in>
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
In-Reply-To: <20261214-sm7550-soc-id-v1-v2-14-05cf157bf454@inferno0230.in>

On Mon, Dec 14, 2026 at 11:06:32AM +0000, Aditya Choudhury wrote:
> Document the Camano dwc3 compatible.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---
>  Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml b/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
> index dcc60562c585..a12eba900895 100644
> --- a/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
> +++ b/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
> @@ -24,6 +24,7 @@ properties:
>    compatible:
>      items:
>        - enum:
> +          - qcom,camano-dwc3
>            - qcom,eliza-dwc3
>            - qcom,glymur-dwc3
>            - qcom,glymur-dwc3-mp
> @@ -364,6 +365,7 @@ allOf:
>          compatible:
>            contains:
>              enum:
> +              - qcom,camano-dwc3
>                - qcom,eliza-dwc3
>                - qcom,milos-dwc3
>                - qcom,nord-dwc3
> @@ -550,6 +552,7 @@ allOf:
>          compatible:
>            contains:
>              enum:
> +              - qcom,camano-dwc3
>                - qcom,glymur-dwc3

You have more instances with difference in interrupts?

Best regards,
Krzysztof

