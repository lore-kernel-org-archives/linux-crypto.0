Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497301;
	b=2R/+Yxrzp0qUPpBAXg5/xhBl1DvKLYhSTrpCx00irk39BLQWwvKYzLtsSl4i8TQVTVN4
	 +70hk1xdP+L6/hRNWcuyd6gtQfPWUOYFTWl0i1bL1/9DcQ+GtlWSdJ50HLvKJQanSpYgo
	 8hMDB4iwYBRvnCMM6qAg6SzrYdPXCoXkYVtDJUE7SQzxGBJxxioUivEixBd7AwJyhWuhD
	 4Cu9b3Qg8cSLMpT0nIdP/2H3AiX1jnaZTS0ekniTJFoGnYXqq+ME+cFp5dYzMFylqrPGc
	 5oryWuEa3ZbS4IEftqx8A0EV+YkfE+yEqMHfRT1dlVs8YrBZANahPfUKrjW+GLUUa8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497301;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=lcdRRBthmetOaiiMNfKlICz9nLpCbZWfUO4+B4N0bVU=;
	b=n1meEAxWBrRyhQTufMkjpLKejW41KFULYyt2dC/8XnTOlwH8zWYAEOdK9zlzmVPQgVU5
	 5SGsLTNQyZBakgHp2MXoIMHLfAIjjaRbNJbqkP7HxziSNdGcEUUU+DDFHWAhk+OeJi5d7
	 7h7UzDaJTWsBtqZaNKG1iEvrSKh3vrX7c4m4TgfjJMNPpG3EXS7l983mZYKkzfnpiP356
	 XAUV0Bs2F6vw895+V+4lZSZ/pbWNy8Jz5emq/+Xf6Xq2EzhCnDaQ7tid4WN1GUlFX277l
	 Vq7tYZkXW4HtQ8+cIEpW8Md3VxDdUHe60xyuVaj+WficatElu5JciyuwOl+7Gz23+tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UYzrno75;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id E1B69606A681;
	Thu, 17 Dec 2026 08:48:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UYzrno75
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id BFA7A1F01564;
	Thu, 17 Dec 2026 08:48:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797497300;
	bh=lcdRRBthmetOaiiMNfKlICz9nLpCbZWfUO4+B4N0bVU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UYzrno75/SBQ1OOD5am4Yoay5D17j0SePC5JBX/S08mbDTI2G3CgqFYNK18qtyKnZ
	 heC99/Ct59wxnqE0fF/G/xf1GrFQULiKJAbVIr7TO9MzOl4u62ZF9WQ4cpQA6o8AyJ
	 9ykO53YXvCYGXlWQRndceo1LTabDR1zt1hljVYkHsaoo7ej2ObgFSzR4iNYC/feWcU
	 w4fG8KHAzSWl/pKt1/pPDFerPR/ZrSpcxmtublzQ9+Yt6241/7X1Ev+VswWJJbnCTe
	 1DBaT2Lwjo76URUkBkdsUdwJ8KS7vP/pDZZScakGh7QCapy9m3p19u4HJn95264E/2
	 LENIb3fCruQ8Q==
Date: Thu, 17 Dec 2026 10:48:16 +0200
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
Message-ID: <ayOh0N0rA4LCcEUx@kernel.org>
References: <20261217000802.3450604-38-jarkko@kernel.org>
 <20261217074342.237968-1-jarkko@kernel.org>
 <ayOS3wBg816YgUDh@kernel.org>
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
In-Reply-To: <ayOS3wBg816YgUDh@kernel.org>

On Thu, Dec 17, 2026 at 09:44:34AM +0200, Jarkko Sakkinen wrote:
> On Thu, Dec 17, 2026 at 09:43:42AM +0200, Jarkko Sakkinen wrote:
> > From: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
> > 
> > The TPM2 selftests do not exercise TPMKey policies through trusted keys.
> > Test hierarchy parents, PolicyAuthValue, PolicyAuthorize and PolicyOR.
> > Verify that recovered keys unlock dm-crypt volumes and restore EVM keys.
> > 
> > Use tpm2sh from Bash to build the policies and load the keys. Skip the
> > tests if tpm2sh 1.4.6 or newer is unavailable.
> > 
> > For modular trusted keys, also test recovery after reloading trusted.ko
> > and rebinding the TPM driver. Run these tests before dm-crypt pins
> > trusted.ko and look up the default TPM again after a rebind.
> > 
> > Link: https://lore.kernel.org/r/20261214021420.1799762-1-jarkko@kernel.org/
> > Link: https://lore.kernel.org/r/f93c6958f38149d82a46a205e94842cd69209dac.camel@HansenPartnership.com/
> > Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
> 
> This makes so much more sense.

Additional test [1].

serial_lookup()
{
       local key blob result

       key=$(add sealed "$seal")
       blob=$(keyctl pipe "$key")
       unlink "$key"
       blob=$(with_policy "$blob" "$policy")
       key=$(load_policy "serial-$$-$RANDOM" "$blob")
       ring_contains "$key"

       keyctl setperm "$key" 0x0a000000
       result=$(keyctl pipe "$key")
       [[ $result == *"$policy"* ]]
       if result=$(keyctl session - keyctl pipe "$key" 2>&1) ||
          [[ $result != *'keyctl_read_alloc: Permission denied' ]]; then
               echo 'Expected the other session to be denied access'
               return 1
       fi
       unlink "$key"
}

[1] https://lore.kernel.org/linux-nvme/ayOeFw4YZpWJYdBr@kernel.org/

Br, Jarkko
