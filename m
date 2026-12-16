Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797464676;
	b=tIWyZGghS7d0s7D+XnojtJ7T/OuKB9no6pVxUZH5GZ6lNI50OI7nl5tV0gJu4JkNJ00Z
	 1IjzdBj05iU4U5tRkfPmNi9R+MKGZ7sQLKVmm9KfU6v9Hv3+FC1l2Zj8vukeDNEUt5f+o
	 qrIkFOz1AX+lD8VGgSkSmzmWdPdhvSkvzS25KtP9/2k1Fq0AYQAGUefnYlXlfS7zyKzPA
	 hKz2Jy6vnCiiw2dB/5mE85N4TZQI4Jur64z3kPGIsnym4raGBfzw5bwJAHNzN6cRu8o60
	 LVXDNEPh3RUAdqZyRq2cVAxck5of/s6YGyGLGoBIQ5iJGQEuGGrcNYoCPbq8MfDkT8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797464676;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=hxP+MAw1HZ1c1FZ0lZKQv/hKtj0LAeKwXPoG1WMes1E=;
	b=AjxaSt0ZW3SCOoAxU8ZTBoQEzeRHXnRDntkMNzGRuZX4+1J2E5LdFV2BB5ZTwETQNdGV
	 Tt03rc+4Z46xy7gTMby3oGa4qteSBQLKZ6P8yM7D6whY2AL5XkrXcdeGJw39INWhpaQBc
	 mSBWnlup7mzLKMVsKjYM5P/cS99z0LuL+0t4lVa36oI5EcFnCMluKzVfHREFAqMY4P/cD
	 kagDF3yBxrGFdzAyT/fPNpbqAxMpAfFXqZpZ9/iIBD/JKExyk2lPBGTJAWO1xHbyotGay
	 fG5wd6FfJ9GURb2W2wQMVkqkQ3+WG5dCSLfYJBeowdit3qUbGSp+POJINfHt6uIE6NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KJP4cWju;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C107606A320;
	Wed, 16 Dec 2026 23:44:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KJP4cWju
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EEC91F00936;
	Wed, 16 Dec 2026 23:44:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797464675;
	bh=hxP+MAw1HZ1c1FZ0lZKQv/hKtj0LAeKwXPoG1WMes1E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KJP4cWju0XQLOnfIS83+dtFXXKhh1en5Fd7F6adzRPNpoS9NjtEZ8IoI4G8IBSPqr
	 /LjDmxZ6g67vN2MXOjSrw2UkDTS7skcCQ5FsiGdHWNoGNtAHth8KfN9AgYjgfYpike
	 NF5f8OnUA52+my7ErtkkCCSL/IhyeuczU7deprBaMpq8bj2GKKHYq1sI21+Xmixu9I
	 5g1aFLxzlrEgh5EeiZMgliJzZANjBY7F6o2td5o2JltbDS/xdIDYjvn6lfo8Ohz6TX
	 zcESIMEmBAH2vJfBD8nvMm90E8EJNukq/9NDcN7MTIHkQiqbQBSG83nLZrThZb9z2S
	 3aYtBQG2HowwQ==
Date: Wed, 16 Dec 2026 15:44:34 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: stable@vger.kernel.org
Cc: linux-crypto@vger.kernel.org, Herbert Xu <herbert@gondor.apana.org.au>
Subject: Re: Apply "crypto: algif_hash - Allow hmac(sha512) for unpriviledged
 users" to 7.3
Message-ID: <20261216234434.GA2092@sol>
References: <20261029230724.GB1254086@google.com>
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
In-Reply-To: <20261029230724.GB1254086@google.com>

On Thu, Oct 29, 2026 at 11:07:24PM +0000, Eric Biggers wrote:
> Please apply commit 80fb9a85807177d3ca64746d59a68b1c6e8f20a6 to
> stable/linux-7.3.y, as it fixes a regression in being able to build the
> Fedora kernel RPM.
> 
> - Eric

Ping.
