Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521400;
	b=oLAjwhTZM9EXRszWXyEj3XQJnbxQN8c/SxaK3Fdjb3ulnlD3Vvbs5wvYsQgOcclO47o5
	 DzZ1sc+kbjGjeK2WFUK+COzEY1XEB6BI1rkedn0ELmj+h2h+Aoi0ZIDaKgseUzawVDG3F
	 Bf/KiLJXkBoWIwbqWJE/lNBLqF2/d6O5bZqqeDLJg1z2SivTWVx+CHok5h+xLhTJeBwxw
	 OtIwqrytO9p0SVAHd2AR69ufRvJYEUZDKQrdJYd+YdDvsmJTEamAp6rVvbzkcBrVmDOaQ
	 n8YXzSRj03dS8IYsCpvdxvcstqW+6wQ3aAHapcWuEGTU/4wiGBa5BvC6Cp0v/dMkWNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521400;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Nwf0HEYp1q2yaOqPkAAzeHgI0qCPJDtI/GDlU8X1w88=;
	b=RVBmMHT+3ovm+50uBbxDwGV/4VJ3O5VNyFvhHmqFebt2EJQVXPxR+abNEp3mfiHiusII
	 OYPYWI2FHk1eL7lg5X+Z/ZsDkLhW3588i+hMTGpB/xK9GvwRBf7US/12UvLt7WMM/6P2L
	 PPPyQSKSoFHUY+dPHfWHDXf/AdrS3+PIjZ7dhOXe+hOGOQJfYURszE7jDC+DYxlVizK7H
	 Ia+4CrHo5yxjvwb+6YIAQG+iOX80hGluY0Y/HL2/B6TEZVGXgl/ejh3Ot6z4vKaLIlRWH
	 So2PsUe5sSmr7diFxnY26K/Wq52awlXHo//jyBwWPxmFqrxBPS3ej49rdxqVkfSqOdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jzFvdBqT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id EAD8C606A31D;
	Thu, 17 Dec 2026 15:29:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jzFvdBqT
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 1AF151F000DD;
	Thu, 17 Dec 2026 15:29:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797521399;
	bh=Nwf0HEYp1q2yaOqPkAAzeHgI0qCPJDtI/GDlU8X1w88=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jzFvdBqT7ioZUxeeO4Czi5SMJtHJ8pDpG/HrbKk7IoT+P5KFgnopjFv8VbAbYA9D1
	 KqeVNjgMG+uzYizrdxbrhIFYLMNrbG+3XlKeshG/fBZCgf/iVsx+iHZP+TsxOPY3Ya
	 RxG7GNYpkGiZz9Nku0mqdL/ALaF7gUiwkbR87niN1WaqssjyaHAkhTWLZA1XOmAr0y
	 MaRn1GZXn4qWqOQh4aUDBsnT84I1+BhxOY1KtHKsKuQ+s+2PYFff5GTjNSu2QBnRRu
	 fFAPGoWKIdAOtDDYUfcEQcf3mhUlr7CsiioLAYz+41q2vB0epZyizuf1FfS6YqNEAR
	 oeNVEMS7KkaxA==
Date: Thu, 17 Dec 2026 17:29:55 +0200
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
Message-ID: <ayP_88KSPe21y09f@kernel.org>
References: <20261217000802.3450604-38-jarkko@kernel.org>
 <20261217074342.237968-1-jarkko@kernel.org>
 <ayOS3wBg816YgUDh@kernel.org>
 <ayOh0N0rA4LCcEUx@kernel.org>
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
In-Reply-To: <ayOh0N0rA4LCcEUx@kernel.org>

On Thu, Dec 17, 2026 at 10:48:20AM +0200, Jarkko Sakkinen wrote:
> On Thu, Dec 17, 2026 at 09:44:34AM +0200, Jarkko Sakkinen wrote:
> > On Thu, Dec 17, 2026 at 09:43:42AM +0200, Jarkko Sakkinen wrote:
> > > From: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
> > > 
> > > The TPM2 selftests do not exercise TPMKey policies through trusted keys.
> > > Test hierarchy parents, PolicyAuthValue, PolicyAuthorize and PolicyOR.
> > > Verify that recovered keys unlock dm-crypt volumes and restore EVM keys.
> > > 
> > > Use tpm2sh from Bash to build the policies and load the keys. Skip the
> > > tests if tpm2sh 1.4.6 or newer is unavailable.
> > > 
> > > For modular trusted keys, also test recovery after reloading trusted.ko
> > > and rebinding the TPM driver. Run these tests before dm-crypt pins
> > > trusted.ko and look up the default TPM again after a rebind.
> > > 
> > > Link: https://lore.kernel.org/r/20261214021420.1799762-1-jarkko@kernel.org/
> > > Link: https://lore.kernel.org/r/f93c6958f38149d82a46a205e94842cd69209dac.camel@HansenPartnership.com/
> > > Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
> > 
> > This makes so much more sense.
> 
> Additional test [1].
> 
> serial_lookup()
> {
>        local key blob result
> 
>        key=$(add sealed "$seal")
>        blob=$(keyctl pipe "$key")
>        unlink "$key"
>        blob=$(with_policy "$blob" "$policy")
>        key=$(load_policy "serial-$$-$RANDOM" "$blob")
>        ring_contains "$key"
> 
>        keyctl setperm "$key" 0x0a000000
>        result=$(keyctl pipe "$key")
>        [[ $result == *"$policy"* ]]
>        if result=$(keyctl session - keyctl pipe "$key" 2>&1) ||
>           [[ $result != *'keyctl_read_alloc: Permission denied' ]]; then
>                echo 'Expected the other session to be denied access'
>                return 1
>        fi
>        unlink "$key"
> }

I'll post a new version because supporting signed policies via policy
subcommand was not a great idea.

Thus signed_policy() bash function was still a mess, and my first trial
for tpm2sh signed policies does not work in use.

I'll upgrade tpm2sh and then the patch set.

Br, Jarkko
