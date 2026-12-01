Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796160056;
	b=IcI1eyolvjgTnG6Ou2h7kNVyKw6CgvBHt8XDSz2JXC3EHqjPP6T4iSG4pmxZCY7yluxh
	 wSFkjhnJQXGtLKlM0gR7ooDcS9j2sX3Roe9LabkBp1XayLUwFksgSJIkLEQaTP/qMgK/K
	 FEwTKqkz1cRfzRoXLqu3aycSNSzLD/Fzbw0IYAjWqVR5/suWp8UwlLJ5VIoKoPf0VLwAT
	 7OgfWvqJzUDWDtC4Z4hSFSYhn4ttvz7evhWd6Pp2y8G8AyqVO6G/V5go4sssY6M9K3KKP
	 jfQzTBMfyk0IBIJ5xM7f6z61gLy64YScuzJ3t2S+hb9COV8uKDb4ZqhKJcju0X6nf5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796160056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=5dvqAcd209rEHq/Ox82SroW5IwCVLNDrqVn4yJcVexY=;
	b=xamUMxz6J+O1zcUJ51/6GJktAc06DaaA3lYokJFkGzjZj+lICHHzYli55DFefEzbeuJ8
	 o/qdqFac6gH3G10RrK/7MSxE08S0ciaHkIauVzUNPRiPld8R3hGdmH7vn4o2qfedm5NWK
	 dj1ZKuEGnADYlMNmfptn9sX6VOnOXKMmAPQT610IFfU2WQ3wr6sVYx6H9VbdIan7xVtWU
	 Os1vO6vU16UryctoS+gPgCP84bRbWWMBfY2gRqWk+CD62ESPfX8GyNsdUdKRbEk4ZBR8Z
	 ZtyPP0FScZ9jjPiR4k+jxJeX+wqivvw6eaopYdPdP1fDK+tv6LiPOZZR88qTuf81npA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Oc8bycEc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B17AE606A320
	for <linux-crypto@vger.kernel.org>; Tue,  1 Dec 2026 21:20:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B17AE606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Oc8bycEc
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6ba4ce91e21so657a12.1
        for <linux-crypto@vger.kernel.org>; Tue, 01 Dec 2026 13:20:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796160054; cv=none;
        d=google.com; s=arc-20260327;
        b=Gd+4oDf7WGMbW29bPIVi21OqQ/+T34fywSCE5HX/J178BUGvctMmrwaR3r8rY+SdXH
         +alg8yPYoyntQB8DmHFvcz/W1opu1HdkojmCFXbSc79dhOYSc0zSl1/urKtfypkdg9/L
         hnqKz8qXiw+XkuD6c86r9fvd3oafer/IbIQb8dB8r5geuqESZ/w+EgGqd7aI+Ly8Kldg
         n4ZyRwUirwfGEjHlzAFwLMwkDBfwfQxbcW+GhUMNolVs0CUZOeV8gwJdiptndlOpzZzZ
         kKloozGlrE9IzFL7iR8BfvCw2Wjh6Psz7FUI/YspLI07dLiMtzxdg9KAlOR3VdsB/bFO
         rumQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=5dvqAcd209rEHq/Ox82SroW5IwCVLNDrqVn4yJcVexY=;
        fh=Wu1uoDN1oa66BIqbZE9waOTId5unfLeq7QI/bGeG18M=;
        b=iss5dEoO75dITabdWypm83V6ctMAFaqR0pJmedku22UjXZGuMyqtgXqqAfEZ/tYsHl
         hXsvlACGRUGJwiu/pFSl/MOu52fEFSaKEmzYvqGj7y8T1hSwGJEqDYz6F2rwIn75+VPZ
         FlVd9p+oI5RfZ2/LAlATPzu8DZl04jbGH2v6s4idH1sob2TrDUc7SbV2yxQKs0W2ENgn
         x3YTQiRsYmK8HdMaCQWVWkUyBvUWOSxTw47xBsOzWEPsXrhR2k8HiYkKaVclVexmgKgO
         f31KiQs9bh4trOsKMmXqwizaLLlJoC53zapIKDQgPG+NdGB2ua47JuhtBOTtsh8wwiXE
         o8gw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796160054; x=1796764854; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5dvqAcd209rEHq/Ox82SroW5IwCVLNDrqVn4yJcVexY=;
        b=Oc8bycEcVVOIGPyZfoBfGWVHuCFtp89qqg7N6FA1Z5xt03D9aZRTeanNrXaAsTiNHl
         kNTgZoUX54tPS9cF4OCLU1qMtbpnuLh4i3ITRJOW1cRo8rm1O3puWR1PRZFpfhxpO7Na
         92cHq5U3ASa9Zi2Ue/Z5JUfIpsSQZi2bGdNW4acTdqFxLq9WAoItaBgBuk32BwAdyRr/
         6ZnmxntsB5Rk+BCg9d4atGYFJHfLz4vI5JZvdxTlUxajW4l1eNUrXiVjPDDtxLiF4/k1
         yPDbExCfwxSN8NpGoFRkycEa/DqIbdQzJ0GIZGpkTB2jLRIjP3wHlFXHujAFB5mXFjVS
         3ZBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796160054; x=1796764854;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5dvqAcd209rEHq/Ox82SroW5IwCVLNDrqVn4yJcVexY=;
        b=FIrcIQmQU0QYAlubhq2kPGF6uM2NsvMvhxDoebZEmeqipI2vfqutGoQFfxMde0xt6i
         Fqu8TQD/qK/a0p/lSKFQy/ScxUx5FJXysakJVlvJ9qjM/9P/hxkLdJLdCbykHbzDuYU9
         ddEnWKxHfs8t7ADu9p27Em6MueRxyg8AREQrFMhEO639V0s64QHFjJlwVG1rUJSJ8UfL
         OHSYpZVbRlkZFiM+T8D1lulX4PBE9MqwwWDXAR9j8wVP81b1/nKvAjP57lO64TYCEXN1
         ADThkAB8y7B7KjnWD0IQ3B77Xlwa388JbX+sN7y0ZPX2HpKm0bhO52iocfq5l0Iayiwg
         K75Q==
X-Forwarded-Encrypted: i=1; AL+hErFGPVBTn5wRzCcgatIYybp1GDGouixkkOQ9P9sXEZx8Kg7Qt9ES80dxlM0hDF9FCd9qzp7Eyq6YUT8rz2c=@vger.kernel.org
X-Gm-Message-State: APuU4Z+EGBrdW/NY0LA6YaEcx457pfy7+WOVbkOucJQL/pkh0GnMF/CS
	fOFUSpgQZbNrrFQLRR6kzJm9DulmBLKpvbSW9Rfbq7BL5YXscdNiwJ9Nqtoo+LOzV0VM5+c6jlO
	cF285CsJidi/ag0ezqNA6p9WD1xtr/FAtn71xlFk=
X-Gm-Gg: AZFdTZexHitd1XjCvkz1Ls0mwHm5ek3NZ8OO6pKyruWzr2eqa1E4LPQXyLQcz0C9Qa9
	d3K93jatHU6GWEuk3uw1QpE/z5EPBTmGidkoKt8Xj0eLECvun4JGgzanxALw4/rsWYZPYYvrYg+
	lMUoFKK5fFSiugoaTWhw1hfgju9cSXhrcEmg6OGaZJ7f8M04rRTsL8Z1Kh6MQNPaslAX5rAdXg1
	hYlsZXNCkz04iuX1xpxEHb6oh9UoShR8AwKFqfV6j8riTdb0lP8NCjtFpoZNsdxH6JUg1O0Zsom
	e+n7UkQoggj4Rf9d6t9hUDGr2kUu/4+do+t0dhgJ1tu3Tn65/gVDFg3Rfd+U7kBSXfSLkw/+VsS
	Z/1Rzlrx0v2K8U5Jpmi8BES+ceGdMIZLE6f57xefnyeBXwUnq7jJKF1/hzyYshpE58g==
X-Received: by 2002:a05:6402:501d:b0:6a6:7dff:61ab with SMTP id
 4fb4d7f45d1cf-6ba6edb6a8cmr960803a12.15.1796160053709; Tue, 01 Dec 2026
 13:20:53 -0800 (PST)
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201052947.2306233-1-gokul02k@gmail.com>
In-Reply-To: <20261201052947.2306233-1-gokul02k@gmail.com>
From: Jacky Li <jackyli@google.com>
Date: Tue, 1 Dec 2026 13:20:41 -0800
X-Gm-Features: Aa3M54pwRoB8yRS3_vfCnVtmKgchgrRgaXJHGvRdcppKY5ngx9amE20RVnL9lgk
Message-ID: <CAJxe5cuYaUJFBOmvC72TSK9Nc10Jh=b2s9TO9sto0VVXrvu+1Q@mail.gmail.com>
Subject: Re: [PATCH v2] crypto: ccp - Do not hand a short INIT_EX file to the firmware
To: Gokul K <gokul02k@gmail.com>, Ashish Kalra <ashish.kalra@amd.com>, 
	Tom Lendacky <thomas.lendacky@amd.com>, John Allen <john.allen@amd.com>, 
	Herbert Xu <herbert@gondor.apana.org.au>, "David S . Miller" <davem@davemloft.net>, 
	linux-crypto@vger.kernel.org
Cc: Sean Christopherson <seanjc@google.com>, David Rientjes <rientjes@google.com>, 
	Peter Gonda <pgonda@google.com>, Jacky Li <jackyli@google.com>, Atish Patra <atishp@meta.com>, 
	linux-kernel@vger.kernel.org, Tom Lendacky <tom.lendacky@amd.com>
Content-Type: text/plain; charset="UTF-8"

Hi Gokul,

Thanks for the patch, and for the Cc.

I have no objection to the code change -- treating a short read the same
way as a missing file is reasonable hardening.  My comments below are
only about the changelog and tags (I wrote d8da2da21fdb, so I may well
be biased about what it intended).

On Tue, Dec 01, 2026 at 10:59:47AM +0530, Gokul K wrote:
> sev_read_init_ex_file() reads the INIT_EX non-volatile state from
> init_ex_path into sev_init_ex_buffer. When the read returns anything other
> than NV_LENGTH it logs the fact and then returns 0, so the caller carries
> on and __sev_init_ex_locked() passes the buffer to the PSP as the
> platform's saved state.

Calling this "the platform's saved state" is a bit misleading.  In
__sev_platform_init_locked(), the driver relies on the PSP's integrity
check and the SEV_RET_SECURE_DATA_INVALID retry path to reset invalid NV
state.  On a valid read, sev_init_ex_buffer holds "the platform's saved
state", whereas on a missing/invalid read, it is just zeroed/garbage
data that is meant to trigger the PSP reset and retry.

> For a truncated file that buffer holds a prefix of the old contents
> followed by the zeroes the page was allocated with, which is not a state
> the firmware ever wrote.

An all-zero buffer isn't a state the firmware ever wrote either (per the
SEV spec a fresh NV buffer is 32KB of 0xFF, and that is also what the
PSP resets it to).

> This dates from commit d8da2da21fdb ("crypto: ccp - Initialize PSP when
> reading psp data file failed"), which stopped a failed read from failing
> the init, so that the PSP is still initialized, but left whatever had
> been read in the buffer. Before it, a short read returned -EIO.

That is an accurate description of what the commit changed.  Leaving the
contents in the buffer was deliberate, though.  From its changelog:

  Before the first INIT_EX call, if the content is invalid or missing,
  continue the process by feeding those contents into PSP instead of
  aborting. PSP will then override it with 32KB 0xFF and return
  SEV_RET_SECURE_DATA_INVALID status code. In the second INIT_EX call,
  this 32KB 0xFF content will then be fed and PSP will write the valid
  data to the file.

> This is not what the interface promises. Documentation/virt/kvm/x86/
> amd-memory-encryption.rst says of init_ex_path:
>
>   If the file specified by ``init_ex_path`` does not exist or is invalid,
>   the OS will create or override the file with PSP non-volatile storage.
>
> A file that cannot be read in full is invalid, so discard what was read
> and let INIT_EX run from a zeroed buffer, exactly as it does when the file
> does not exist yet. The firmware then repopulates the buffer and
> sev_write_init_ex_file_if_required() writes it back, which is the
> "override" half of the documented behavior.

A truncated file is expected to fail the PSP's integrity check, the
retry path re-initializes the NV state, and
sev_write_init_ex_file_if_required() overrides the file.  A zeroed
buffer takes the exact same retry path, so I don't think the current
behavior violates the documented contract.

> An interrupted write leaves a full-length file holding a
> mix of old and new bytes, which a length check cannot detect, so the
> reported failure is not fully fixed by this patch.
>
> Fixes: d8da2da21fdb ("crypto: ccp - Initialize PSP when reading psp data file failed")
> Reported-by: Sean Christopherson <seanjc@google.com>
> Closes: https://lore.kernel.org/all/abSWm4wyY91I4zf8@google.com/

As you note, this patch doesn't fully fix the reported issue, so Closes:
is probably not accurate here (maybe Link: instead).  I realize the v1
feedback pointed you at d8da2da21fdb, but since that behavior was
intended and I'm not aware of a failure it causes, this feels more like
hardening than a fix, so I'd lean towards dropping the Fixes: tag.

Thanks,
Jacky
