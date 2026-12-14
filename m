Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=83.223.78.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242157;
	b=HuwyHvqnwcM92MEvd6/fIddJXwcFvVaKOKMs2fwVcdXEPxyXoX0h6D5nMe1yD59HRVYm
	 C2DjQidPNCZt2ZKFjkQcAd7eQvpie4Gljz74McPXbOpkUDX/Lzzbt2Xo1r2mQ0363vh3f
	 qL+uKoJd1tuBM3mx1kzOiTlXUd6ckV7MRJeONRHDGHl3RPWvqm9NuSDa+zIw1hywCvMhI
	 4ERUt2cF2juN1fja1NsNvnyaSzm3PjsOnBwkkD9g7z6dn9Gn4XdXi1AGSv+zbkAkj5umg
	 yUdnQG/Gzu3+xWGViuaqLGBwKWGvpRFIQZ4RgJ08fPTWLahSP5dY2zQ0zysbzTB8l6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242157;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=dL6N6ksOlHQNhtR3EMe8NXBQDu9YYpsB397qa+CZYcU=;
	b=tx8nhtyGELVJvnJYyIOSWReEU2grZZsle/1VNppG2tbf18D8XoaM4obEhRNCLi0SxMjQ
	 hNqn+4elexzSsj7CKEwnHm3yzmb9QCukA/dIAzoaQ55RBRTJ9SeMHlwwfngDT3OTuZEuF
	 iUX3KMgmUmURzSv0N8HSiY9QIVHn4/PILidhGuJfaLihalA76qTYXc8tS1q9WkEydDOmH
	 6ywMutyFOTNMWkfOZduxxQs5nh2C6rWvbtcjk6sumKWd2oFjVzYXbeaVNgh8WppSwV7z1
	 +waWDSHphZU8YWcn5UdyRc8qYRa1UB3JFFWoOt739LGsx4jjnIE/apu702BFSqIzwfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=wunner.de;
	spf=pass smtp.mailfrom=wunner.de;
	arc=none smtp.remote-ip=83.223.78.233
Received: from mailout2.hostsharing.net (mailout2.hostsharing.net [83.223.78.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06A24606A327;
	Mon, 14 Dec 2026 09:55:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06A24606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=wunner.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wunner.de
Received: from h08.hostsharing.net (h08.hostsharing.net [IPv6:2a01:37:1000::53df:5f1c:0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "*.hostsharing.net", Issuer "Thawte G5 TLS ECC P-384 SHA384 2022 CA2" (verified OK))
	by mailout2.hostsharing.net (Postfix) with ESMTPS id 8C0396C7;
	Mon, 14 Dec 2026 10:55:47 +0100 (CET)
Received: by h08.hostsharing.net (Postfix, from userid 100393)
	id 84DB96018CF1; Mon, 14 Dec 2026 10:55:47 +0100 (CET)
Date: Mon, 14 Dec 2026 10:55:47 +0100
From: Lukas Wunner <lukas@wunner.de>
To: Eric Biggers <ebiggers@kernel.org>
Cc: Jarkko Sakkinen <jarkko@kernel.org>, keyrings@vger.kernel.org,
	linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	David Howells <dhowells@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Ignat Korchagin <ignat@linux.win>, James Morris <jmorris@namei.org>,
	Marek =?iso-8859-1?Q?Beh=FAn?= <kabel@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	"Serge E. Hallyn" <serge@hallyn.com>
Subject: Re: [PATCH v3] KEYS: keyctl: Introduce optional
 CONFIG_ASYMMETRIC_KEY_PKEY
Message-ID: <ax-9I9cPMVvCongk@wunner.de>
References: <20261212232652.4115402-1-jarkko@kernel.org>
 <ax5wT1ZmN5pjNR4C@wunner.de>
 <20261214032500.GA2112@sol>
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
In-Reply-To: <20261214032500.GA2112@sol>

On Sun, Dec 13, 2026 at 07:25:00PM -0800, Eric Biggers wrote:
> TURRIS_SIGNING_KEY is a separate key type that doesn't use
> ASYMMETRIC_KEY_TYPE or ASYMMETRIC_PUBLIC_KEY_SUBTYPE.  So, KEYCTL_PKEY
> can't depend on or select ASYMMETRIC_PUBLIC_KEY_SUBTYPE.
> 
> Also, enabling TURRIS_SIGNING_KEY shouldn't silently enable asymmetric
> keyctl() operations or CRYPTO_AKCIPHER.
> 
> Having a hidden KEYCTL_PKEY symbol selected by each provider, as this
> patch does, is the right design here.

Understood, thanks for the explanation.

Aside from splitting out the cleanups, this is
Reviewed-by: Lukas Wunner <lukas@wunner.de>

The patch may cause breakage for iwd users who don't know that they need
to enable an extra Kconfig item now.  I'm not sure if that's okay.

Thanks,

Lukas
