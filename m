Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583436;
	b=al6hKNv8QVO2o95sRcxr2mDHdHK6z1fIRbdR7Ci+HKWit7xCWMI+ZmGSUCjMRfpP6Fax
	 1X6Y/R/uHM7hnQ7Oo9rVWadCSTt5JYdiaWV62n6bLDcrhZ4NuCQpScoDIM6TAwy9VVOc0
	 PMVKIIJyFtTR889sznsPXXDYi+a0LPmNqeQFiIo6d6GtDsq0XBJ/N/PMurTZpZk4s7Iul
	 XUYrsgd+Cs+xBYBN4/r10OAhdMUu/CKoE3yYSlvAkDINsWsWIjA8ya1wP0qtxubZJocrA
	 6i/Y96NZBNKVu/j3emN0AKoLDz4o0kVRQTQI9Aq33jmiof7ADPzrc3VsGaWEwi17ImQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583436;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=jWEpNLSv3hhIhH6Uy7cEyDGcNfqqmU21Wy5SB8hKaXI=;
	b=gFUxI1kleasuIWmJu2/Df6/5uJ7yxRMPctunnAOfjj9BFBf6miVWCDbFW4cB3T005Q+P
	 zR+ma3or/q3qKfnyEpgsqzwmAh+nvrtxKckNiJwMykbN07a6UVjktr2nvmED/nguUEyhv
	 9WTFjxYAVa78phzUrz0TVTcLoxJwcRpNMlS9ehYUInOI87YvJvjGhH5maFFzyDcDdU6tI
	 NX32XyVHfn8SRxA+n/Y1ycB1y3Da0MVhWk2QTKorH8FKt5Mbt1uzHjpJSqUwR8joROxHP
	 Ow7Xw4A7SuQTP1RIzOGLTUJxXEcbRA9gMsig394rHc4t4N4zDc9rY/gXryA4oUj7kWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fdyKf3mR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2A3C606A6BA;
	Fri, 18 Dec 2026 08:43:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fdyKf3mR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 714EE1F000E7;
	Fri, 18 Dec 2026 08:43:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797583436;
	bh=jWEpNLSv3hhIhH6Uy7cEyDGcNfqqmU21Wy5SB8hKaXI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fdyKf3mRluGVnxbFLj5Xkj3qwJ2Gd9sJBtEOdpoB6UZsjpsBj1IEZA2JE3UvEMK+G
	 bCKVYVkh0+iP1spI8MPXmZPu0mQTkFF5imNEsUknMeFpoP1zFOwojlUpgacI2s81B+
	 h5s9+a9dvxl9I89SaaeynobNxshcaqn0Kx0eHJJe6E3n3rPaaM3B+C5ttPg4pEo07d
	 q+KfU53BDQG7sw4lR7qJkU2xnQwFErLMe/cMeAwS7Z7omjxhJtGEH2crAIK5HsraY4
	 kQnirLQ47XvpNW83bVkWuS3x+27EqTIltA1eRpwHmakyIOTgqzqtvyjAYxWZivpZpc
	 QFUbs9NmlQ0FQ==
Date: Fri, 18 Dec 2026 09:43:53 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Frank Li <Frank.Li@kernel.org>, Robert Marko <robimarko@gmail.com>, 
	Thomas Gleixner <tglx@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>, 
	Thara Gopinath <thara.gopinath@gmail.com>, Jassi Brar <jassisinghbrar@gmail.com>, 
	Bjorn Andersson <andersson@kernel.org>, Will Deacon <will@kernel.org>, 
	"David S. Miller" <davem@davemloft.net>, linux-crypto@vger.kernel.org, devicetree@vger.kernel.org, 
	Abel Vesa <abelvesa@kernel.org>, dmaengine@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Bartosz Golaszewski <brgl@kernel.org>, linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, Vinod Koul <vkoul@kernel.org>, 
	Herbert Xu <herbert@gondor.apana.org.au>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Ulf Hansson <ulfh@kernel.org>, Radu Rendec <radu@rendec.net>, 
	"Joerg Roedel (AMD)" <joro@8bytes.org>, Srinivas Kandagatla <srini@kernel.org>, 
	Guru Das Srinagesh <linux@gurudas.dev>, Manivannan Sadhasivam <mani@kernel.org>, 
	Zhang Rui <rui.zhang@intel.com>, linux-mmc@vger.kernel.org, 
	Neil Armstrong <neil.armstrong@linaro.org>, linux-usb@vger.kernel.org, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Lukasz Luba <lukasz.luba@arm.com>, linux-phy@lists.infradead.org, 
	Georgi Djakov <djakov@kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev, 
	Amit Kucheria <amitk@kernel.org>, Wesley Cheng <quic_wcheng@quicinc.com>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Robin Murphy <robin.murphy@arm.com>
Subject: Re: [PATCH v2 19/22] dt-bindings: mmc: sdhci-msm: document the
 Camano SDHCI Controller
Message-ID: <20261218-diligent-visionary-crocodile-9abb10@quoll>
References: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
 <20261214-sm7550-soc-id-v1-v2-19-05cf157bf454@inferno0230.in>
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
In-Reply-To: <20261214-sm7550-soc-id-v1-v2-19-05cf157bf454@inferno0230.in>


On Mon, 14 Dec 2026 11:06:37 +0000, Aditya Choudhury wrote:
> Document the SDHCI Controller on the Camano SoC.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---
>  Documentation/devicetree/bindings/mmc/qcom,sdhci-msm.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




