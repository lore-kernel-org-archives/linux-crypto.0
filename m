Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797488108;
	b=sLVZ9DbeW9qsXunfY4H7hGGrl1/I1S7E7WxwxZi7qk2o/re+6961rOgl3OAd0fRYSyI4
	 ifacNaq1dDPpy/s9f2KqO/6D7niFfZJOAFH4pL/h8S+pISGVhNpkio/9Ysj357XYTZErP
	 e017QND5mW1e16bgV90/V2eUTsrP4LICeEAyrAIz9aXT/gbx/7fmJnY5+/xIoCL85mSzA
	 2X2svGVYRvzvbpy1dqFX5qeJh1s2xEm+Nd91iKxlKV9Z9p5QetcSk1aE4FgWChIZSyPgN
	 9kxTXAi/AE0ANSQlSGw7MdjEZ2+6bf7H3f+YiMuDtQqqqVQHpZ0MDIiDWbktAEX7Nfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797488108;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=8Yzu4D1QWCxtpI2K2sT0EhlhiIq6ZTBTTGtGchBRUcQ=;
	b=459ukZlE5fjHjcIcda2x9+BHoCJA8UkHzkIM2qlAwxwvluevI02HbXEXq4yHQmh4Wb6c
	 K8+e4d0p+PQL0hb+EDFJ9UV4XluJ4htB9kUaeBf7uh3Ngr9HyqnS3ZPfkVJC2PvnFOL90
	 L+KRZxcxtKCUFWWC6E3kv6dKpZab7+JX9SPikAO2VUWXfTQ6C3/9LdwEBqiouw1+kROLN
	 zwl0ftTcpMg94Og2Wq8WZr13jPRdRPBak9+eNjn7rQMOo2sutbRIfVdaN8RCO78WxkY9w
	 7mEWxdImPVLOa2vEucTQZBJVwNoPID8HnHTzuLec8RIBE7eOELYA2XKc2oKBVfcJcaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IxaSi7xZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 20CB6606A31D;
	Thu, 17 Dec 2026 06:15:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IxaSi7xZ
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 4396A1F00936;
	Thu, 17 Dec 2026 06:15:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797488108;
	bh=8Yzu4D1QWCxtpI2K2sT0EhlhiIq6ZTBTTGtGchBRUcQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IxaSi7xZDs7uhbX7rS8Z4oeIvcFhuuYWeR0r4z5W8cTI+MJcy+IFSZ2AFiUMS/BdK
	 RReKDF1Qu1/vEhQbOuHwREJNHH1kT1KrkvMVEVJTBYrxySj8kfTjT7FHf6hNs9IkRI
	 VKCRBb8labwybBay3h7HSEv0q+CrGi+za3/q8mrWOlFdJ/piLSHpPx9EIpNev7Vw2i
	 Dh90WfQqEikcHgx6Fw8sitaZoQFqZ8xKV5hNDk+JEcPs71mehMc/dIwmxYfhwxReO4
	 vcwxHTThfK9ekYAnRhwiHadGeyZ9V8UHgc2gQxe/xvEwqa3//19xvkWxp2Rv9IL+2w
	 S/U3ndfTjswRA==
Date: Thu, 17 Dec 2026 08:15:04 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>,
	linux-crypto@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-hardening@vger.kernel.org, linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	Ahmad Fatoum <a.fatoum@pengutronix.de>,
	Ard Biesheuvel <ardb@kernel.org>, David Gstir <david@sigma-star.at>,
	David Howells <dhowells@redhat.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	Hannes Reinecke <hare@kernel.org>,
	James Bottomley <James.Bottomley@hansenpartnership.com>,
	James Morris <jmorris@namei.org>,
	"Jason A. Donenfeld" <Jason@zx2c4.com>,
	Jason Gunthorpe <jgg@ziepe.ca>, Jonathan Corbet <corbet@lwn.net>,
	Kees Cook <kees@kernel.org>, Mimi Zohar <zohar@linux.ibm.com>,
	Paul Moore <paul@paul-moore.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Peter Huewe <peterhuewe@gmx.de>,
	Randy Dunlap <rdunlap@infradead.org>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	sigma star Kernel Team <upstream+dcp@sigma-star.at>,
	Sumit Garg <sumit.garg@kernel.org>
Subject: Re: [PATCH v4 37/37] selftests: trusted-keys: Exercise TPMKey
 policies and key recovery
Message-ID: <ayN96CdUfQDO1Mxg@kernel.org>
References: <20261217000802.3450604-1-jarkko@kernel.org>
 <20261217000802.3450604-38-jarkko@kernel.org>
 <ayN5yBOdiMQcgh_x@kernel.org>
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
In-Reply-To: <ayN5yBOdiMQcgh_x@kernel.org>

On Thu, Dec 17, 2026 at 07:57:32AM +0200, Jarkko Sakkinen wrote:
> On Thu, Dec 17, 2026 at 02:08:02AM +0200, Jarkko Sakkinen wrote:
> > From: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
> > 
> > The TPM2 selftests do not exercise TPMKey policies through trusted keys.
> > Test hierarchy parents, PolicyAuthValue, PolicyAuthorize and PolicyOR.
> > Verify that recovered keys unlock dm-crypt volumes and restore EVM keys.
> > 
> > For modular trusted keys, also test recovery after reloading trusted.ko
> > and rebinding the TPM driver.
> > 
> > Link: https://lore.kernel.org/r/20261214021420.1799762-1-jarkko@kernel.org/
> > Link: https://lore.kernel.org/r/f93c6958f38149d82a46a205e94842cd69209dac.camel@HansenPartnership.com/
> > Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
> 
> OK, so this could be whole a lot simpler if written in bash. I was just
> in mindset that I could not use tpm2sh command in it, and this is why
> the somewhat large C based kselftest.
> 
> If that is fine, I could do that, and this would become much more useful
> for review purposes. It would of course have `command -v tpm2sh` as the
> skip-gate.
> 
> This is something I wanted to do but somehow ended up into this odd
> conclusion that I now regret.
> 
> I mean this is whole a lot more digestable and easier to cross-check:
> 
> 	id=$(tpm2sh load 40000001 --kernel volume -I volume.pem)
> 	trap 'keyctl unlink "$id" @u' EXIT
> 	sectors=$(blockdev --getsz /dev/vdc)
> 	dmsetup create data --table \
> 	        "0 $sectors crypt aes-xts-plain64 :64:trusted:volume 0 /dev/vdc"
> 
> 	# ...

Another thing I regret was moving tpm_transmit_cmd but it does not
really change anything functionally. It was just convenient during
developing this but should have been reordered at the end (but I
forgot).

Br, Jarkko
