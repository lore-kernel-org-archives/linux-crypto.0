Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599117;
	b=hgLgXmZDove9whhMYJiIWGQ9wGSkmqfpjBUGOaOlHiBAiOPPtKwbb7/bRi8xcu106ovi
	 rG8/YKT/FlWlsJ09qpTLArzQxlzc/gDBK4+VOZnbNXHKIFKELzhG3jZrz8nydQX8cZ3Xj
	 KTwTtMCASPbhOTIx/1hMNeQ0Nyrj7jdZoBLm0y7k0/scoiVK1IutpKqRQwYAct/oGZkFC
	 W6K2ul9d0lrg0zfrIbDdbvnHBs4lZA+nxrZGtPTggBApAKBGwIuuLpFRFfOOdaoA78sq5
	 VOL7wABXjKz0fvr0OJUilC9IzaWDogYh7aivNw31hinXGgqY+obLFBUmZq6bICaBeyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599117;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=S+oEbgJTNQu1frmxr6PspHg49r4qirZ1oEEI+ObSIZs=;
	b=NIjO4DLr44H6Aml0VeqX2YyH0PEtL5n6s0pG+HY6z1DwIr5fc7ZjBShYsjN0mwDaQq/9
	 F8qCh4CyIFVhXdS0o4AWy6wI+04CPOHi3x/jx2p5+O9ASy3vwKKbeGzmiUSnU0KQpVRmv
	 ZeO84D5wf0u4uQYpr9cpYNVkPMhRCAwiRMKZBe1nPMv8EXkwjpTAlNVBmT8UKLYYgffFE
	 fkPX8Uv0f84Rr3pjO6VoVogAY5WpB0XMH+/lc6HbDRj9EfKyDWeCu7xh6zWAzFyw+w7xc
	 /29dEQfPGH4HKEi0Bvi1dLpZTLD8KPRDXvmIQmmVHFZcQfbXTE9ZnNGAGE090YZclYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gvRWOdfY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id DED67606A684;
	Fri, 18 Dec 2026 13:05:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gvRWOdfY
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 82ED01F000D9;
	Fri, 18 Dec 2026 13:05:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797599117;
	bh=S+oEbgJTNQu1frmxr6PspHg49r4qirZ1oEEI+ObSIZs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gvRWOdfYEZSps8hb0kd5FVin05cOLoXcMqVRswbdig4elhkNB8rxEPjdTHDwjI1Va
	 NneBKlY0qUjHpE0FvmwN10UHKZqo+QDxy6d7LVdUyNBE9UvmG0ASYJnz2Yi+HEVGoJ
	 NcVSd6wpb+QD7dHaQLntdca7Mnw8UvNjj3jE2NwKlq9xWsb5jgskCpjIlASyzYHmjC
	 3IFf563H0OsTtbxB45veUm0bLY88aNnlik/0120/Rr32SF3uWG2URMjH9ribOnmcpl
	 Vc4SxCNPKYIgTmlH3WS29+LMQ7G0fMZ3+Ks37yXxdWzUxQpWPnvdZpZ6LiUzEKh7R3
	 lPY+mFk+RxYqQ==
Date: Fri, 18 Dec 2026 14:05:14 +0100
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
	linux-mmc@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: Re: [PATCH v3 02/23] soc: qcom: pd-mapper: Add support for Camano
Message-ID: <cr7alhvbal5uftkbyevawjkert42jjzoqdhh2b2d3v6fflu4ci@lujw3wpbcymx>
References: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
 <20261218-sm7550-soc-id-v1-v3-2-33971f121835@inferno0230.in>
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
In-Reply-To: <20261218-sm7550-soc-id-v1-v3-2-33971f121835@inferno0230.in>

On Fri, Dec 18, 2026 at 12:24:59PM +0000, Aditya Choudhury wrote:
> Add support for the Qualcomm Camano SoC to the protection domain mapper.
> 
> It has the same exact protection domain configuration as SM8550 SoC,
> so reuse that.
> 
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
