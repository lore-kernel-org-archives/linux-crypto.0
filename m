Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261487;
	b=ewR2Zch6cabDDVZZFxAGTeIQUn+7P9t0UgMyvc2vOcOkOm4Q4183RgpOq6fydjthDN7u
	 hvnTtK5SE3o6mz3n3/W8WviPnWbcdpMbxqL372UJmksEFlbOZYNGiD43zDkJEBGwF7xgh
	 c2ajA2knyC5EYG6LnO/9eJ2LLgTl3Ttnhzq4v+Zs6gVeMrYS3jBIfPGfWKl5efIRqRTmC
	 LqrQng8hbrjOeZd7zO629bv8kYKUnlDFjKpdEUHkH3eZHXSuRhrTb48wswVM7E3aVwUjT
	 XreA4eMWtLYcghPZAlNBq+gS8xK3fHeqwmEG3R6Uahpsc3lNPkoA/nNEy1MSzZCp00Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261487;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=kkqTvs/Ib0RC3o74H9oEXnC9Pjjv/VmjSFhvLAT8vZI=;
	b=R2A6LAhxLT3R141kMVaW5URsvHlDkIlXJW55b3p8B89HJi9bxgYdbdvZxM8hVF6wmWr7
	 KhEHIjQrd6xLRpbtplTfpr5EuSJK1Dn6xem81sdzYGYBffFl+f7gI85hwQ9PwhcgJ5rT6
	 fheyc0mJS2jj//fdvVzfaahJdQ13JUlU50Fg2mQwycIAcgoMNtJWEKJpPqCUAu4EZ0LdL
	 oqgdeMORX/O7Mu153H1DQkWRciSN5ooEqr+P0P6biqyIievB12Zuc1eSv8jFcnQ600X9d
	 p0NZtDSsm5pFJ4zNubj4voBL9yju+VtmzncWp13JcDtfQLZGMHaDyHwlu4Y1mXtpx3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YHi7uZvi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0F33606A31D;
	Mon, 14 Dec 2026 15:18:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YHi7uZvi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9823D1F00936;
	Mon, 14 Dec 2026 15:18:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797261487;
	bh=kkqTvs/Ib0RC3o74H9oEXnC9Pjjv/VmjSFhvLAT8vZI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YHi7uZvia4dYN6nLjHoFjBtTapAS7LdDLbMW7iiSbxoiqm5Me02kzG3udT8c8iQKn
	 Wbftl22hlpnLpkRhcwLeSrxgtllfxQxuya6XQm7EeMMMAiQwZUks7OMhCoAH08o/jw
	 Z6dceJ1tuMIaLXLsHBALGWYQ6ahZD5Dphh1agSlC0Vnyh59rZcoAIJw30mWgzP7Vmy
	 KbppzWnRF9K3tqfKDtQtcgWrTJai1tlazb/pP6IetSnsE1aP5rKJ11E5MtyILkZjGZ
	 3YudIXCvHMmbKUnaXDtLVsMqcZ9QMbODmrL7pZR/RlNVL6i5gPdzun6gQIfkXoEgal
	 udsKjNm8iJqrw==
From: Will Deacon <will@kernel.org>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Radu Rendec <radu@rendec.net>,
	Robin Murphy <robin.murphy@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Stanislav Aleksandrov <lightofmysoul@gmail.com>
Cc: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	iommu@lists.linux.dev,
	linux-usb@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-crypto@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH v5 00/10] Add initial support for Qualcomm Halliday and Samsung Galaxy XR
Date: Mon, 14 Dec 2026 15:16:59 +0000
Message-ID: <179725588170.445748.6282745945605361189.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
References: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

On Thu, 10 Dec 2026 14:20:40 +0000, Stanislav Aleksandrov wrote:
> This series introduces initial Devicetree support for the Qualcomm Halliday
> (SXR2250P / Snapdragon XR2+ Gen 2) and the Samsung Galaxy XR headset
> (board compatibles "samsung,xrvst2-rev22" and "samsung,xrvst2-rev25").
> 
> With this DT and the driver series, the headset boots to an initramfs
> with a shell over USB NCM.
> 
> [...]

Applied SMMU bindings change to iommu (arm/smmu/bindings), thanks!

[02/10] dt-bindings: arm-smmu: Add Halliday SMMU
        https://git.kernel.org/iommu/c/38f890edea54

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev
