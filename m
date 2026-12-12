Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797071051;
	b=uFWGUOE/EI412QtRbmVVxSvsn2aNDXNgnlxCyiXBjn/2lilIynC2G3LtUATakIbaKPi9
	 wHe60tBtJZaYRkCp+ppiiYRu3u9GL5uj+YOWd9fb+KBRRd6APq95DPIKkUDD2ETt4Mw7L
	 eYmPs4XBgJEmT1fK0eUPq0VcFeE2KwTx5xz2f+XXwIF3yu4JoqDtGkhHvwKtEJvx71tZk
	 gG+EQ9Q2/dSq1U3uLc6nSEvfu6Rc9C/C+mIU/Eq5sll7F2gN39iKqK2oCqZtmz3TZ/yZW
	 zM8VnHEEfYKP+6p6CRCDd/IKeNGv8OCLawA2Ez4jR/icyQizvaCoLDgWX4wxSJOgtDQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zvmYaL/6v6uoIUoFUPgcYuZAV6a/iy2+gdjsbrerPXY=;
	b=gAMT9LdZo33h3IqPGITX/kRB3GvPG2GuG0KHtw7t3y8Hq1aQupU/i/DiBfDiHKdGT9KO
	 XYzcbgp/ig/J8p5jjzjUyWjumpHLul7P0DApY/NTH+7O+m+PPTW3m50dIYcS6/vyTxsIC
	 fEu0SQeAeVoKbKJvXN50JwByOrmws0HgblUK2O3D0/1017qap5ugI8b/huQwl3ACUEnrY
	 H/w7LzGl/KJgzDb/2EM6B4Cd19aRlzFvdfPDe31s9m0WtZKzsmEGbQOtr7sRXcqYvx323
	 ST1MStZfR1mQ6s5eo+z7sCfqne5hHeIIj7UB6PW/fDY8azwt00V/bmhP1VjFt8qZVcQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bolyki.eu;
	spf=pass smtp.mailfrom=bolyki.eu;
	dkim=pass header.d=bolyki.eu header.i=@bolyki.eu header.a=rsa-sha256 header.s=google header.b=w4M574lo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 541F3606A681
	for <linux-crypto@vger.kernel.org>; Sat, 12 Dec 2026 10:24:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 541F3606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bolyki.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bolyki.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bolyki.eu header.i=@bolyki.eu header.a=rsa-sha256 header.s=google header.b=w4M574lo
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-6804a308d57so1460713d50.3
        for <linux-crypto@vger.kernel.org>; Sat, 12 Dec 2026 02:24:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797071050; cv=none;
        d=google.com; s=arc-20260327;
        b=pvWdc/KoWqDGY5VlMC/4tF7druvLh/HJviHLyjjiV9gD53RT1s6FGs1APLDQfY3n6u
         fqVyGhmNpB/Hf+lAk7jrqfgdAsCGcB/ZpWXUSELBp8Ktwz/PT6Q7P9Ng1GktGFN9L2aX
         E4OdsUVfAzwcIfXXhKVUWUnYoofmWoCq/KEmhly9w2r+ObBoON/kDOwyNzeB830GC6kU
         9ysZ89Ecf4ZGfPDI9cACnzLIvTEfTL5BZCXecWNNsSYlxJScwe1ybZM9n9FisDQDTmKU
         +Z/IBWUPImyVu6xyThBxceJcC9L5QHZD1sbjRue84CGddG32R9Pn3ZWkg6YTNTgnBS90
         WElQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date
         :mime-version:references:in-reply-to:from:dkim-signature;
        bh=zvmYaL/6v6uoIUoFUPgcYuZAV6a/iy2+gdjsbrerPXY=;
        fh=HA8Reu2QJHpB3179HUNP0KMfycX+Mb/CEQpC1klAANA=;
        b=EVx2wZ31ewhBNNARQf1vgSAnxZXXAYJ9njC0dV2yCFjkISux7yHyyIk+zsJK8oEOze
         ZhEuGFUENLZfurpx4TUH2RjYslQyRzNTt3Up4hNFxYDaQbo8/m1sRcfqsQXfnAxhS5Qj
         D2kPzHbkunXmmwwbwADO3/ghL3zFsQxL6kfqRqIQvPP6hLwfPh1slnU3aHn8z6ipmjyg
         mqXSzEtdHx9Zvt9oj03dP6rAjbuJcAN6W9I1fSAIQO18cuMevM+DDeqi2CJpCARyhyrH
         rIKjuoOcUc4p0y4YejWam4p3VoM3MnMZA7rDLD+ELWdicqwTtifFn3uU0/qscZjad+C9
         bUew==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bolyki.eu; s=google; t=1797071050; x=1797675850; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zvmYaL/6v6uoIUoFUPgcYuZAV6a/iy2+gdjsbrerPXY=;
        b=w4M574loplsjYI0WlCl2GaxgNjWeA9CS7Wl7GJUz1Mig38ZP0MsdqRLvKXxMfKpgwa
         D5wZcugSgqvLAV0y2MehU+3cGahGGUjvx7/D+hcUJRqZ5sXd0GdXLaCXEs0AN/3STFt3
         kUuxrIQXZcd05Wfuk+puvj7/zQzEMYRROffbaRBalyA3y5t495Tn/WNw08HLk4HvarNn
         Mxc9ozQZZDSi8Se4aWo1qklR39Z+FVD6IZmOv7AmL8HkJoweWtEffrKiMGb6dd0fC3tt
         IWG4F/SUR3OytK2vqMpvBNgcvNdqvxXbNnIpwluMQNgZgt7tvoGKTjNrNxGDaWLOrxyt
         Fahw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071050; x=1797675850;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zvmYaL/6v6uoIUoFUPgcYuZAV6a/iy2+gdjsbrerPXY=;
        b=w320FQmi6EmyUfLZvDXMn5GjzwlmWsvjeVhJgQ8fl1IZ+DOLNGhTnNPF01Ilm6t0hR
         ZqAwy+VuforcI4P5veRrbvhtnMf/lad3eB6lP6FvZ3GxlwBubb29W1rj+Pp3XI/kWEsn
         StzmkDTVvbmLWCTlaXa63RiWk2D3vMumjVpik8hAXIX6rvHYV8hCkM2n+laA2Vk1OkmK
         3LNaE5B5nqyv95ojTtKDzDxNJEg/ILNAjJqVbW/TPl9jKZDc2fLpBKCoe/IfVaeSdjrW
         kX4+dzz0GPIaMBA2agC+yVSDlQ7YXpQV8N+/LPC5bnV3y3/a6JQwGq0EPU268g2idmsx
         25MA==
X-Forwarded-Encrypted: i=1; AL+hErEUMHa0EA7WYogYrYax22AXCLA5ii3QUjpyJniXojsnyj+Pe2m7Viq+dwMj08/onHG3hdd+YyYZzbPdDRk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBLoxFIJhAxZKAnblBaL8Hcc37MNAV2TKj6NySwHa0dEtp/JRI
	h8hwfFXS1TToavMihowDG8v3ojvlU6SLU4r2GpkHI9oz9Gq/yPqIpePQiVwf9u2kc2u+8i0RHca
	0xdVJiK2OQNcnwv79BoW6M+liyz+mVLZB5Z7TYDgxi9o=
X-Gm-Gg: AZFdTZeyTfFacVVt5RTNcS8MRLS6Jlg5fBMAuHnDOYbsiNTIiXKAtekRvRQZPmHqlz6
	z/5YgYQGEOLxuTN0j4vauXKDr6iCu/bL2NqC6NQk5E/F5QVGEyiwj6KWA50qdsbCdTzSGgcnxqA
	0wgDr3zWaYMhCyTsuEOCo7hR+m9PyWEtoLiYCMKD4v38/6odQDSa+4p3L+HlnuBRp0CB1l/Csbf
	EkCD5odJJu/zPPvUA0pyOFOog137PqqfeY4BPBtjpHFh3ozG43Zn27qCFpwMaeKPoJA4x78sDIF
	rxczCCCewmWJi49GJwiCt4wPKbnvwSLUUorEmMvihV2XqO9Coj9fVcIvhLSPeBO+qKijS0jM4J6
	jcVnlhaRq0XPkpi430XcectNk7RYA1+CO7DCR3E886wUtq1Qg4rewfHL+/Uw1LlWqGOLJjuAdwY
	BjNv/nJCP9Vov2xueI17kkeuofhVh1f4YRHiu+cwtpdwBk3W+gjmLjfFY4Yqo=
X-Received: by 2002:a05:690e:11cc:b0:679:985a:3fc3 with SMTP id
 956f58d0204a3-68067e6698fmr135378d50.85.1797071050321; Sat, 12 Dec 2026
 02:24:10 -0800 (PST)
Received: from 726680399651 named unknown by gmailapi.google.com with
 HTTPREST; Sat, 12 Dec 2026 05:24:08 -0500
From: =?UTF-8?Q?Gy=C3=B6rgy_Bolyki?= <bolyki@bolyki.eu>
In-Reply-To: <20261209111108.136545-1-ampr.mhd@gmail.com>
References: <20261106200423.37769-1-ampr.mhd@gmail.com> <20261209111108.136545-1-ampr.mhd@gmail.com>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 05:24:08 -0500
X-Gm-Features: Aa3M54riBkB-htOYoRMEkKuAPb_5Sb-L60D-GWEDofZkNOcH5vqAoIqQfARPgz0
Message-ID: <CADaX-_ZkQv=dyiaAbGpJa5q_bt1tTRCJNqxqAyHcvPPapEz3fA@mail.gmail.com>
Subject: Re: [PATCH v2] pkcs7: Return -EOPNOTSUPP for data-taking algorithms
 in pkcs7_get_digest()
To: ampr.mhd@gmail.com
Cc: dhowells@redhat.com, linux-integrity@vger.kernel.org, 
	keyrings@vger.kernel.org, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Muhammad,

(Resending as plain text; my first copy was HTML and the lists dropped it.)

Thanks for reproducing it independently and for the detailed write-up;
your UML numbers match what I saw under KASAN.

On credit: your v2 found the wrong digest handling for data-taking
algorithms, my report covered the stack overflow it causes in
ima_eventdigest_init_common(). Reported-by for both of us on the final
fix is right, as I said on the list. The final call is David's.

Yes please on validation. Once David posts the messageDigest-based fix,
let's both run our reproducers against it and reply on the thread with
the results. If David wants your reproducer, sending it to him
privately makes sense; mine is available the same way.

Gy=C3=B6rgy
