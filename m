Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493474;
	b=xz1OO1M50LJLbrA/sNleg/byC3GIKc6R0c98b1lfG5lIRcZPSrmYPTvvSzUxRFLnfDT5
	 KMUtRIRaBXxq0yKOVl956f546drtgR4AW9yWOXqgiEMgOHoNkcjH12Cs857HK73FJQ1/t
	 x/sYSAtX62p5hy8nlmnl4DnTgB/F/eFq6LcyRd4iqAzayj/ylnLuFx+vL/JeLS/2KkUer
	 rsDEzS1s1iedvsIRQ3fFRQHfJw3eBvmNZw3ydkU1uGoRdeA5mObZArYXHWF2S5hkOAcHb
	 OnFMzFWsideFXb91MbE53i5DCWHqgrpEthEx7Tg/8IOnAPpo8nQq7w8CDNZB54k+hlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493474;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=dIk8UdK5yBeTZA4oRO9NcF6bdYSn8BN/l1BvMdgozBE=;
	b=DWCo6SIsPtBiYhjNd+hd1pte/EIton+kPg/4Ofvbos4rORx/VrdiVS7it86KzjoLfUyX
	 6licg2RXz0uaWqIFeoyqeax9Mueb8OYa+rA3GgdoNOv/+oRbm9l2jCm+gOrmAv2Ydu/RC
	 +TO25sz+PArOes1AfZqOeJbEnHQ8GxM7aoH1lS8pjUcHlWvr2ecpe3tf59u4TUNzYAvHX
	 uxofgY1EZFxME9AA325lX1qZb+0GMuIfcAnJ81q+Lex+Lw0y/vu/ARgykO8seBqOFyuly
	 kXjznnHGarj6Mf7RKmiuFuLHH2MAjcSKGMy2ETwETpPZNMt8tRmALQjaXYf2qrYKB0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eTLU932I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id C3946606A690;
	Thu, 17 Dec 2026 07:44:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eTLU932I
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 99C4D1F01565;
	Thu, 17 Dec 2026 07:44:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797493474;
	bh=dIk8UdK5yBeTZA4oRO9NcF6bdYSn8BN/l1BvMdgozBE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=eTLU932IWGZsn1zYYcP+J8O9vvD/P4HWf/A8gDxJMH9vAeUWAiERspXk59HNGq/re
	 tg3ZyYYWMqDiI2p4ttNhmZffMCgqpaakScV7eVvbfCbzkZWr/xFzh2wE1ez5PYPAkK
	 aS9NHk/VFdfkyaH19eVzYCVmidMO7UhsTbTwsGzw3zADLycNRB+gXthPIqgbFO+ZES
	 CZwQh2MDOeWHX2W7eK0AV7/mJZp+6Kxon7qhgW6v+xAor4cwx2eS8lfU6oRoltr501
	 9lzE0kxc2k3jo1Bn7n2GlzKyxuM7joJcy5/c51rG7cl6MVeryB0fK7bOVilQ6OumXP
	 D9AikyRzlgKZA==
Date: Thu, 17 Dec 2026 09:44:31 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: jarkko.sakkinen@opinsys.fi, linux-crypto@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-hardening@vger.kernel.org,
	linux-integrity@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-security-module@vger.kernel.org, a.fatoum@pengutronix.de,
	ardb@kernel.org, david@sigma-star.at, dhowells@redhat.com,
	dmitry.kasatkin@gmail.com, ebiggers@kernel.org,
	eric.snowberg@oracle.com, gustavoars@kernel.org, hare@kernel.org,
	James.Bottomley@hansenpartnership.com, jmorris@namei.org,
	Jason@zx2c4.com, jgg@ziepe.ca, corbet@lwn.net, kees@kernel.org,
	zohar@linux.ibm.com, paul@paul-moore.com, kernel@pengutronix.de,
	peterhuewe@gmx.de, rdunlap@infradead.org, roberto.sassu@huawei.com,
	serge@hallyn.com, skhan@linuxfoundation.org,
	upstream+dcp@sigma-star.at, sumit.garg@kernel.org
Subject: Re: [PATCH v5 37/37] selftests: trusted-keys: Exercise TPMKey
 policies and key recovery
Message-ID: <ayOS3wBg816YgUDh@kernel.org>
References: <20261217000802.3450604-38-jarkko@kernel.org>
 <20261217074342.237968-1-jarkko@kernel.org>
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
In-Reply-To: <20261217074342.237968-1-jarkko@kernel.org>

On Thu, Dec 17, 2026 at 09:43:42AM +0200, Jarkko Sakkinen wrote:
> From: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
> 
> The TPM2 selftests do not exercise TPMKey policies through trusted keys.
> Test hierarchy parents, PolicyAuthValue, PolicyAuthorize and PolicyOR.
> Verify that recovered keys unlock dm-crypt volumes and restore EVM keys.
> 
> Use tpm2sh from Bash to build the policies and load the keys. Skip the
> tests if tpm2sh 1.4.6 or newer is unavailable.
> 
> For modular trusted keys, also test recovery after reloading trusted.ko
> and rebinding the TPM driver. Run these tests before dm-crypt pins
> trusted.ko and look up the default TPM again after a rebind.
> 
> Link: https://lore.kernel.org/r/20261214021420.1799762-1-jarkko@kernel.org/
> Link: https://lore.kernel.org/r/f93c6958f38149d82a46a205e94842cd69209dac.camel@HansenPartnership.com/
> Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>

This makes so much more sense.

Br, Jarkko
