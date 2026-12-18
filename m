Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599310;
	b=JzEboRjfl++OL6LVCBYqHZ4or8DAe3MUNiLpFbpDitMYHr37n6xwXImn1Om1zxU1hN75
	 z1kZT4F/gr6Bkv49N0ANcK07M3QnHvZr159JxbitWoUxz4Bkurj/3fVyJtA8jDaPRU3TS
	 eam5QsWGPGYhrtDwHi6pSukRO2Dk0ZbincMvVFyTx6uIzK3aIDoEFK7icJMlZlntoIDve
	 YVGsUOePSIJGaIigZSRC2+IbiSV3qSPaSEUIGDj+pj7rAZeYBCVbScmwIhPxU2lkLqzdM
	 uH23fx4N/RxsekLsoGfM99lTCslMLJk0uXNOEkK4e/pvuzLorKMpRDZG1UqwtChEjsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599310;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=m8AcFCqU8+kQWI//gkndSCJNvqeNd3+694CpqACMKnw=;
	b=lyuU+OFl0ILEDmRK5Memccr/BlB/b8yntO+GH3pzAAanHGDCodDffSTEI3X3pXwYZ+Tz
	 8MPWbbAtegjc00/6XldYU9dMoBHdAr23A9NxR5nr+ZQLTaUra7voViStg1y4gyXoEbo/q
	 iJACFkWsVwUa2/F9II2Vlgrlw+TebWPF2w3Wxil99T0xAMXkIulm5mowNezELm258Yfsv
	 EpaRaG8upxNZUtChy18zuKltu+ZT390VKib2JhGz4y1TW4OO3vYkK7CxKLwHNuwEqiKQR
	 nlkz3asBpVpEMsAmat/R5XIxFxgpf0V/Vzf4d1aRQ/AfLbl4WE2ZRNq7sly2Fehb9bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gqonELP2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 4C8C9606A693;
	Fri, 18 Dec 2026 13:08:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gqonELP2
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 24D241F000DB;
	Fri, 18 Dec 2026 13:08:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797599310;
	bh=m8AcFCqU8+kQWI//gkndSCJNvqeNd3+694CpqACMKnw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gqonELP2lGVbbmoSJekFRvB951CU8nTaOvFhKVi4csPUnMaWzt2Q7Gt2pv3Z9C7ay
	 C2M/StZloThR3UH9sZ3E9dNs5NwWQGHbu3EaMHP3tP1qB4hn+Do35+EeL9fx9AmKI2
	 uT0IR+ubNH5aW7zTQswDV10S1ZmOU406sqnkyFvwg8BK3PPa85gXJ0U5dnTqfG1ciC
	 I6UODVh1ffV4s24NCtTRb15+UV6N66dV3KkFwsuVXnEnByxPHlChCqFVERvwf5hcR3
	 5A6xvU9gCrw/TErvRPOwOGOZLtoB8gLqBYeBYvcSHAxjqRJPrMMvPpS5IpvbvHXamR
	 IICcf20Ng5+iQ==
Date: Fri, 18 Dec 2026 14:08:26 +0100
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
Subject: Re: [PATCH v3 13/23] dt-bindings: soc: qcom: qcom,pmic-glink:
 document Camano compatible
Message-ID: <jvmxv4dsvmplsgtxpyadrey4ku53e7dcztnzhcnpsfj4egcdwa@qowcjwfhogfp>
References: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
 <20261218-sm7550-soc-id-v1-v3-13-33971f121835@inferno0230.in>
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
In-Reply-To: <20261218-sm7550-soc-id-v1-v3-13-33971f121835@inferno0230.in>

On Fri, Dec 18, 2026 at 12:25:10PM +0000, Aditya Choudhury wrote:
> Document the Camano compatible used to describe the pmic glink on this
> SoC.
> 
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com> 
