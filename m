Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796814684;
	b=fB7Qk2Cu6rrPQVZHVvpHNnArImAnSxoiW08jJ+Eeioh0eqwNxuviJDq78P7N1V+B37RV
	 C7wd3vTjQm1gv5qCCobb6tvONpQPItPs1NnxMzOmt8752PFSQdjOjRZtvCTUmbdRjB1Fj
	 cE7MGZsrpMmIt6UG09ZMPT0BnnSc98xGP9mGZJJIsOBnrz+DAP811zbmT1N5hJjFBt1+S
	 Cxp4NRvkvcmUYbZu2FU3yAWGRMoImiaAk2w2CbMRkSTYLR8vdJpUgRmiCorux21lVOvMV
	 tSeoPFNWM5aR1ocXHPqAOyyde92r9up1XZTiSe75ZRjqUeb3XDtdnL3IU3wUp6nhEkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814684;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=hh3Muc97m3VHansU+0OtUKUfIJu6kKA3tJMMoxZHe3o=;
	b=ktFgbwowe0OHAOCTqz3blkcSSa0ckWffgQD/W6B1tKGBSb6z0s/0YHquPnbWMdeeMYoC
	 sNrEyOETbA4pEdTvgyUOYXxghLT9zp60QnbrUl68p1ypiMFXfUV7pDYtLlk5HOb/tWv37
	 +g50Guz02ttWiU+gdKdOxkohQ2BY6dV/79eqzzkd1StzHSrComE0KAjp1svrGpvsOCs8v
	 L380XvsA6yewk8QY5OtAJMi440MrmolByGZBwyId4jf5OJjGYMBA+XcWvJ6f3avC1JHfn
	 xHFDit2nyOwaZzRAnu6H+itAL53LsBdOXTt/wOGbM2aYE7EIqK1ZUyq2Ein3RjRSXGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L0kiBN26;
	arc=none smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C85EA606A336
	for <linux-crypto@vger.kernel.org>; Wed,  9 Dec 2026 11:11:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C85EA606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L0kiBN26
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5be53e5fce1so938743e87.1
        for <linux-crypto@vger.kernel.org>; Wed, 09 Dec 2026 03:11:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796814682; x=1797419482; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hh3Muc97m3VHansU+0OtUKUfIJu6kKA3tJMMoxZHe3o=;
        b=L0kiBN26/FEZk3Hn6J2euOx8HHTpvvusvNMLO9hsYRDB17GHD1SqpkgHvDU3Y6RY/4
         x2+9ihiAG/gLec4XKIVItCIC4UTMnf7gx/L5UjgG/EcEdanIYI4StMescaik8kTW4620
         oBmwOc51R7XZ+S/nxoqzFDWCQ7EnUgSLy4M03mU42Y4z6WwxDfeoRs2f+8uQhc/0yqfU
         QoHNanPjcFrmhd0WZiZdvjrt7bm38mqEhdKI3lpwNPJoHu597YJRvzpz3PF2yqIaXMsA
         V1eo1YEirl07vL3ZqBNcVi4oRsWqlnoxxT+4UHL7Y/VbS2brGfTDxlBU8BhsfzBmRu+/
         guZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796814682; x=1797419482;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hh3Muc97m3VHansU+0OtUKUfIJu6kKA3tJMMoxZHe3o=;
        b=lDKVV1WFH/or344DFKfTq8lUn+D2TMG3gI9/1nbD/okY0PSwn87PO4Um31sy6QHE1w
         mrDINWjiBW7cwiB/zuGW+cFLEHM85lYaOt2x8x8JpiWs4XIDh2GYldjtflC/n4GVcbst
         dr6vafcMICgGEWdQp7F0LEQN6LQXho2Bv/ua5NGRWkdxC5FI+0GnSgVYgaq2tj3I1Q88
         IQDTnVTqbRniTFId+D1NWepZGDnqDtpcvLU8PVe5wEQ6VzLyXzppWlabP7cWMQKNuZ9S
         P5hdMzVW/3Xc0OOBrzuFLnZHpbWxexgO8KOEpjj6jzvKGp128uEVcnkm6TjyayLRNzEK
         zT9Q==
X-Forwarded-Encrypted: i=1; AL+hErG6pslZ7dt8he0Z9d2U3Q3fgEVnFjS7oGLZ8szYB5EQ1eP9rc1uYfWi0j9u/jIIDIgXYAEGMs+e2n//VC0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHc1lybC8F+nxndoA5ax2AEHfV3RHD8aGdn6wTLvQxy4HiUJQLM
	+eModryecB6CYLUQzD8HWoCdOQkccDdXReZQJ+OCYfok9iirH90eQ0O6
X-Gm-Gg: AZFdTZe53gP//yiiIpf+lM7gPAzd8lAwqemKokuOqJivGjILmUEjZV1DTQUbM8eArur
	8N2cx5uvqY/RDvBSX5nH68R4w9V5SrM2FxHUlKUiB7wv5HUQPlCkcl+Mfm3EuMkyq92NHxKV18l
	QR/8wUy/GP7bfyCfHkGJFrzpevoo1mg5jBJPaIzHNt4E0WJ84jtOCQUGyQAj715rTE+2PIWLfGZ
	2EkxU+ZARFYjis3WCZIuEi0DE51LVLPV4TsUUJeffpTJ9o4YwbQpQu33MchcgfliFbgRa1cmMMf
	1uSVyj42aGZRNhaeaL/gAVyKa7ZMM1axC7LqtN2IYvujE9lF4o94gZkzrWoeNUAjXZ9d2BAcGgp
	XGzbSfQ3w0HCwNV++y+AhD0G/3JwDtX+xqWEbceTTBp6bgMOrzqwtarZp4UJvYoIVmwYboSim+T
	07CLpCOHPR+sKaF3GBnFrKreTa2XS6+IVyYWfCTuF0OOFdNGASfBK23VNoFkT1BEKYHdm/a5Bc9
	FwGVvFjqaMzHj1PEOlBjYCtEUecjLMgzRhCP1WnYLnQ8V8E70Vx9m4VM/vJSVsKz5DBr3SMlWpT
	9gEXGSErqbpa2wb1a3zYZBDCIInx469wtfiX3w6oArXswPWoAciz5nVe6dwbtpVqI46U9Q==
X-Received: by 2002:a05:6512:308e:b0:5c3:a326:5e70 with SMTP id 2adb3069b0e04-5c3b4ba7d24mr685520e87.11.1796814681737;
        Wed, 09 Dec 2026 03:11:21 -0800 (PST)
Received: from fedora.domain.name ([217.218.153.41])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b4595e4dsm484037e87.26.2026.12.09.03.11.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:11:21 -0800 (PST)
From: Muhammad Mahdi Amirpour <ampr.mhd@gmail.com>
To: dhowells@redhat.com
Cc: linux-integrity@vger.kernel.org,
	keyrings@vger.kernel.org,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	bolyki@bolyki.eu
Subject: Re: [PATCH v2] pkcs7: Return -EOPNOTSUPP for data-taking algorithms in pkcs7_get_digest()
Date: Wed,  9 Dec 2026 14:40:53 +0330
Message-ID: <20261209111108.136545-1-ampr.mhd@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261106200423.37769-1-ampr.mhd@gmail.com>
References: <20261106200423.37769-1-ampr.mhd@gmail.com>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I have now independently reproduced the stack-corruption issue on
mainline commit 0fbf78feb38a (7.4-rc5) using UML, GCC 16.2.1 and
OpenSSL 3.5.9.

I generated a harmless test module signed with ML-DSA-65. Its CMS
signature verifies successfully with OpenSSL. The CMS signed
attributes contain a custom 600-byte OCTET STRING attribute.

With temporary diagnostic instrumentation immediately before the
memcpy() in ima_eventdigest_init_common(), I observed:

    digestsize=735
    buffer_size=201
    offset=8

The following operation therefore writes 735 bytes into a 201-byte
stack buffer, starting at offset 8. The UML kernel subsequently
panics in ima_eventdigest_init_common(). Register and stack contents
contain repeated 0x4141414141414141 values from the test attribute.

The guest was booted with:

    ima_policy=tcb|secure_boot ima_template=ima-modsig

The test module was submitted using finit_module() inside UML.

The build had CONFIG_KASAN=y, CONFIG_KASAN_GENERIC=y and
CONFIG_KASAN_STACK=y enabled. However, this particular GCC 16 UML
run did not produce a KASAN diagnostic; I am reporting it as a
reproduced stack-corruption crash, not as an independent KASAN report.

The custom attribute produces a "PKCS7: Unknown OID" message, but
execution continues to the vulnerable IMA digest-copy path.

I can provide the complete reproducer source, signing helper,
module source, build and boot commands, and full kernel log privately
to maintainers. I have not attached binaries or private signing keys.

Regarding attribution: my November 6 v2 patch identified the
underlying incorrect digest handling for data-taking algorithms.
György Bolyki subsequently independently identified and demonstrated
the stack-overflow impact with a KASAN reproducer.

If the final fix uses a different implementation, I would appreciate
an appropriate Reported-by attribution for my original PKCS#7
finding, while also preserving György's attribution for the
stack-overflow report and KASAN reproduction.

I have read the proposed messageDigest-based approach and am happy
to help validate the final implementation.

Thanks,

Muhammad Mahdi Amirpour
