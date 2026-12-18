Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583436;
	b=fXjf0gKHxnh+2DnVu2gU5FF3vTNYlFaIRJXRcaGAgcdObAnu0tK1TOilmBMLs39DEG/v
	 FKJeNI1Z27qMNg9mpDf6NbfMZmi8dOMVCnuFjklWxDrGq3x+LXPmyi1W0YVS2wTRGbYzr
	 dyZeDW9z9s08v9Kmq6XEdvSF6UhE+ct55v3cMB3yeFa94uvaZTKfI2pnlWBrnkS9tTziN
	 0ALw19eVin9muL3JOCtKvhNdwKGXvcGYScz4uoXOWY9XczNSmh/H0rtQihM2uccGjk/Fj
	 DM1Gd0Er928DlcHrsQ1/Cq3AvOPUgm67h3L6S6oxOL8fme5/MktMEdYZF0Gmj7uubdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583436;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ED6UJwUz7MZwRyAdMP4QB4GFjpPVOokuZeAAx61iV+M=;
	b=a+5OL0gYiC+6gv9FP4MFihM8/Mn59iB2hYAIJCrpb8bZMTuFZWHnd6NlDbN19Xo+yP6/
	 t/+wBZhmBC17S+0/xlkK6Fmx0kDkmusiWE9EOnQxu9gPLyrdfnGCibSSCpW9LT9JD5t5J
	 kkQgLjO7IQvBznL0qgWaYNsCXGB1JY+cChHdaYJNHnEgRII1mivnuhi2ICuENblOMzXeD
	 55oR8jc3q0/uUlI/Iir0pROLD5d6twpyRvBZSIWVQz3msuTwH0ItVMKVeXITgMHFJq1jI
	 jO94h5cNLWakeeLmlLqqdsMuMdyN1R6adoTHUJjQyEe4bqEqRaFL72nzGSeUaHN5uog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SNBsIwmH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90F7E606A6A7;
	Fri, 18 Dec 2026 08:43:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SNBsIwmH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 547401F000DE;
	Fri, 18 Dec 2026 08:43:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797583436;
	bh=ED6UJwUz7MZwRyAdMP4QB4GFjpPVOokuZeAAx61iV+M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SNBsIwmH3NGrkcvrYMSmtha98gr9qAoZ4plRbkuXIzx9CdQPLaSwazW8w0aMj4pif
	 fosiOUYbKbnI+UfIfYLUD22k4PXGOZ6efdy4Bx53vRw67tW8mMlzbULCsZUBI7QLtL
	 6AVXGz19yIuDSjnmbEhu/+C3MKY3LAeO4fQGtcHqLcuBqZCN+tUgQWmnb0Mk/Mg4ee
	 02hYAQa0DqKZZFVMkEOnTrJVMKCUdLzoJ6/LsKxFqJpQaemePEeOKeBnYYcXL2VU7R
	 qHfDRUseb5JCr09nAKm/RHPuenlbD9a1HwXTNYY9tR1qg2nxJSKBHgkf9O/EfuJDak
	 Rag4ZiUIgcBSQ==
Date: Fri, 18 Dec 2026 09:43:53 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	"Joerg Roedel (AMD)" <joro@8bytes.org>, linux-kernel@vger.kernel.org, 
	Robin Murphy <robin.murphy@arm.com>, Ulf Hansson <ulfh@kernel.org>, 
	Robert Marko <robimarko@gmail.com>, linux-usb@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, 
	Wesley Cheng <quic_wcheng@quicinc.com>, Guru Das Srinagesh <linux@gurudas.dev>, 
	Vinod Koul <vkoul@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, linux-mmc@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	Bartosz Golaszewski <brgl@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Thara Gopinath <thara.gopinath@gmail.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, Rob Herring <robh@kernel.org>, 
	Srinivas Kandagatla <srini@kernel.org>, "David S. Miller" <davem@davemloft.net>, 
	Will Deacon <will@kernel.org>, linux-phy@lists.infradead.org, Zhang Rui <rui.zhang@intel.com>, 
	linux-arm-kernel@lists.infradead.org, dmaengine@vger.kernel.org, 
	Viresh Kumar <viresh.kumar@linaro.org>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	linux-crypto@vger.kernel.org, Frank Li <Frank.Li@kernel.org>, iommu@lists.linux.dev, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, devicetree@vger.kernel.org, Lukasz Luba <lukasz.luba@arm.com>, 
	Jassi Brar <jassisinghbrar@gmail.com>, Georgi Djakov <djakov@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Amit Kucheria <amitk@kernel.org>, linux-pm@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>
Subject: Re: [PATCH v2 12/22] dt-bindings: soc: qcom: qcom,pmic-glink:
 document Camano compatible
Message-ID: <20261218-quizzical-muskox-of-tranquility-50c2f2@quoll>
References: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
 <20261214-sm7550-soc-id-v1-v2-12-05cf157bf454@inferno0230.in>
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
In-Reply-To: <20261214-sm7550-soc-id-v1-v2-12-05cf157bf454@inferno0230.in>


On Mon, 14 Dec 2026 11:06:30 +0000, Aditya Choudhury wrote:
> Document the Camano compatible used to describe the pmic glink on this
> SoC.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---
>  Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




