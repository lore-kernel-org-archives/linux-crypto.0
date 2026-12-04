Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380324;
	b=Y0hyqL8KBy905wcAvuXfE4Mwgbw3VVr7H9RHYtmK4QbYlY8EbEccNlH+iRWyDRif3Gpd
	 v1/gBKQ3OaVBFa8A9CC6HscpTFK4BQ4zlwla8RwRuey2jd/S3VndbCFSB5kR29I2Hpm2r
	 4lW1qpH62GpqDH+sZzPQGH1fd50uI71bLo9fMfgPwPDvZJ1qTjDD1FYHMKe2BNsrQN3ZO
	 fVpabrRPURpoQlFP4EMpTQhYsoUT6jHcDWpSLxJ+PRALIrerzjyEfRl6PA5mVW7NK5gjT
	 rEEGkS/cR0eehaZpLCe6Gr8NLqzmsuCqg8VPZ5SbO0MDoTAKVzyT0+QjH1rOnJGiNMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380324;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=of6r0IkcjzMwNEuHPokMYw0u68miCFizvpnDykxINJQ=;
	b=AGq4wuzbSoMjr4XGvCDC4d62Sie09wHTFdkH2pIIgHEBUXO7PcBOfxIvnRaU2VIHxt/E
	 FHCXlzEktrqH7ygmhS3e7YsL9PrekCZZFsgIekxWLloDavQiyWOb9xVLkpErj1dng/0uZ
	 qgg52SfDp8pcuyKV1K2+FyDdt8pbjNTLhVaRyhsYEe5Os33uc6M2Oby1/CdSwnavlo7nU
	 hRCl6rOczwo9PSlKbaViStwiqHShDTXmyLdvBmL2Tckg1SZOyDUwXlhqQqT4V1FZcQAKi
	 xsy32Bsdw9r3vB2Wqs7rLwID3hvb4FSaDIVl8MZHX3uw1hOPhi8wxkGfOmBCNiSDxng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=beagleboard.org;
	spf=fail smtp.mailfrom=beagleboard.org;
	dkim=pass header.d=beagleboard.org header.i=@beagleboard.org header.a=rsa-sha256 header.s=google header.b=oXH8Gof7;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1AA2606A330
	for <linux-crypto@vger.kernel.org>; Fri,  4 Dec 2026 10:32:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1AA2606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=beagleboard.org
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=beagleboard.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=beagleboard.org header.i=@beagleboard.org header.a=rsa-sha256 header.s=google header.b=oXH8Gof7
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-387504e1934so827662eec.1
        for <linux-crypto@vger.kernel.org>; Fri, 04 Dec 2026 02:32:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=beagleboard.org; s=google; t=1796380323; x=1796985123; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=of6r0IkcjzMwNEuHPokMYw0u68miCFizvpnDykxINJQ=;
        b=oXH8Gof7UPoHu5WH4lFcVzjb/3r1Ovf66sfwMGZ+MLbqQHmmM98bO+90rFtbkvkhr1
         2vLuYyPmlXGN7YUe+P4a80Focw8Y7Zttq7B1kLkwyJGE9QNAPgqqN1L6aJefyXNfnEOW
         kLTpqxJiW2uYkPMNgqnSSUH3p2JXkNffLZJNOi4h94gvQH9oIpTcx67xN/jaLWU+97JY
         ZjUY2lKvc0mtwQZVjpBkODzCzxiTe3bAV0cVc+9gREQlrVQrBW95IcnzPldb3vnuSNwu
         E7GVlA1Z2erf6aMTaOwYU1I0Mr3VPwcKOUBjoHWEePowxmfP3IBhGR0AmwEJGho3Kdiq
         hBRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380323; x=1796985123;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=of6r0IkcjzMwNEuHPokMYw0u68miCFizvpnDykxINJQ=;
        b=rJDGN1e1ypaHfHFP7oRGXc2NbHAhDW/XXvYIcB9QT6WnPJIPES97Y1UCSDATYO0/3W
         B9fdymo+aQJAhFpuSq7ZRR/C2Lh7dyFhnBY4faql8dlIDggXhIc2a/nka4LUfutEvm1n
         B9AZ7WPeR006wOOwCRfMN8SnS9lHFSXaF8r8v7eD10N9Aq59KJctp6/Z1Cx8YZM1yp5G
         H1x+Q1giBmD4vzJ6lXWWPcueHTY8/dZ3QjUie3Od2J8K6EYE6WMTFEtHCsBjeVQuB2Gi
         +TQ119sbzdluhHpKHDIClssoBGx4uF3OM2Ovm8aw/pOjOBJlMm/xu5V5wcYqutbovnWt
         bOQw==
X-Forwarded-Encrypted: i=1; AL+hErGo38G0WKd5lLWG4qvTXaXVT0eY5M+48VLdxnaCKGUXWB9kSlhya7M6o+ZgE3G2/FRI9vKksY8ucSHBoR4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ruxzOC5HB5ElAVNVMYr+F3M9G7VaX1NeZldyunH4RjJ3JC2px
	a+VxUrvrLHueQVlaV/P2HpPuBmCU35A+TYYK9RdZILxOLrea3O5FJXmSlhz9keoecg==
X-Gm-Gg: AZFdTZe/DzE+f7isX4/KijpUFZXpxycJEyD9mCFdLEEm7l4QTDcde1OjGXNAmBhjDEd
	5kXwrUTwoVIGKf7glQ4Z867RYgRPtQPeU5fuRN5fw+durAwMLPrnERZw3Lnfz1g+uojpe1OonjN
	LDSisiLUokgkGUn2hjx9HmxGaUMsnZpn9Pm+aukGgO0fxgpZC089hqN5XkJjenwNeSzUtBopf26
	GB2JCDOz42N0z/QuVNLlnQHkVutvtC95IYdhHg4c5JAyL+i/oF8L3CNuGNE/SnmZ5NtRPHNlZ0u
	7jA6L5IyDOLIV6l15BFoUXF8FlYpfbUE9wu1wMdDciG/AMshBA6iWo6P1dIo2omJwea6ESLekCt
	VnwmXA67+zREhOQfXEh/8CA4tlEs/vE7GeqhZM+d/f+V52Okv5wz9rKpcMiAHUV1at3nd7aFpTk
	/n5oHaf5fqszGuC8j7GIfhxcfWKPa0EhmA/tEVbWtkGNMPeVMhKjzOo1srnW45W/vTULpOEYR8W
	LUQ/kaIU+K1Jz5T1cBNeY0gMTKmcL9sxRTbVqC/aHQsguOhj5XjA6Y8j/eVWNp8/Pbf9VyGcAeX
	qVaYBxerXLlvAxlCJiFQd6R9R4WWe0awNa0GZSJIhyYP4Q60Wd1y1VFoLQ8jFg==
X-Received: by 2002:a05:7301:4185:b0:386:b2ac:1f17 with SMTP id 5a478bee46e88-3875212bab3mr2322878eec.7.1796380323051;
        Fri, 04 Dec 2026 02:32:03 -0800 (PST)
Received: from [192.168.29.54] ([2405:201:4019:32fc:3c55:6b24:5147:322b])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb368sm9383608eec.10.2026.12.04.02.31.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:32:02 -0800 (PST)
From: Ayush Singh <ayush@beagleboard.org>
Date: Fri, 04 Dec 2026 16:00:50 +0530
Subject: [PATCH v6 5/9] rust: crc_ccitt: add CRC-CCITT abstraction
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-gb-uart-transport-v6-5-668b333ae71d@beagleboard.org>
References: <20261204-gb-uart-transport-v6-0-668b333ae71d@beagleboard.org>
In-Reply-To: <20261204-gb-uart-transport-v6-0-668b333ae71d@beagleboard.org>
To: Jason Kridner <jkridner@beagleboard.org>, robertcnelson@gmail.com, 
 Johan Hovold <johan@kernel.org>, Alex Elder <elder@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Eric Biggers <ebiggers@kernel.org>, Ard Biesheuvel <ardb@kernel.org>, 
 Ayush Singh <ayush@beagleboard.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
 Vlastimil Babka <vbabka@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
 Uladzislau Rezki <urezki@gmail.com>, 
 Markus Probst <markus.probst@posteo.de>
Cc: greybus-dev@lists.linaro.org, linux-kernel@vger.kernel.org, 
 rust-for-linux@vger.kernel.org, linux-crypto@vger.kernel.org, 
 devicetree@vger.kernel.org, Ayush Singh <ayush@beagleboard.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3228; i=ayush@beagleboard.org;
 h=from:subject:message-id; bh=dDM0WDwmPiJ9OeKO9/dUsSPs3MAiLWHW+9mzAe2Yw/M=;
 b=owEBbQKS/ZANAwAKAQXO9ceJ5Vp0AcsmYgBrEpZiFTQVAKx8ibKxCjwH1Ik9gLpy4wXZrPM6n
 v2ucdUJrlmJAjMEAAEKAB0WIQTfzBMe8k8tZW+lBNYFzvXHieVadAUCaxKWYgAKCRAFzvXHieVa
 dCRZEADRpU2qEAXI/43Lc3lwfE8LnyxIcrbRTEIvGRbjH2vv1LWTSFlffxv+1sJ2PA7omwawI3/
 Uhp198fv/t/c65qjMP96gREY8NZfqSba3zCg8m0p5f6JAYimNnfoY1DdqlRJTSpEtCFR1rQ8CSI
 22Q9qvMJLvWcet9mlLDcemODR+Y7t7jvBxTGrIH+CnXXIst0HZYS+L5aR1Wx7leIIBYYRV7r2bj
 0b5F9s/b/HRn63AzzB+yiALArE4mJ73IjPfDAIuUWXevI7D6h2YbGK8XpDIZFK9m0bTZpWl3SOs
 siFgl6HhAKzOEx3eIZMdX6eDZzXdRF7dSAQq9CZ23yMk964Ssi2Dlzt0CsVuVCM7422S5Y2t4WA
 d8a1RG175uylWbJO92/gFzX4OzGeE0W2Rof1ulSYzmf3leES8lIG+cT8KbLj5eWERfT1weKvRf6
 H6GQIOUD5NR7S8y2iGnQPs4tq6ZiijHEqqz+WbFA4LueSWVTEaPY+ayP9mYVTEsVKPi3CtP14qD
 153zrRqwZMIXLVfGMzeJV1qRVhWRUQzYmdB3m04iwHba/ByxHl1cBJYO0R0thrJ4clufN7315uZ
 bA+5HOsRjs+WTo9dNlQ1U9aTKB3WrcXQ+ONLaKkm0OYB+kMXjkgGEQHFJvHhEi15JZqai7VlDXH
 DoAAOTCb6aVodHQ==
X-Developer-Key: i=ayush@beagleboard.org; a=openpgp;
 fpr=DFCC131EF24F2D656FA504D605CEF5C789E55A74

The module is gated behind the new RUST_CRC_CCITT_ABSTRACTIONS Kconfig
symbol, which selects CRC_CCITT, so the C library is only built when a
Rust user actually needs it.

Signed-off-by: Ayush Singh <ayush@beagleboard.org>
---
 MAINTAINERS                     |  1 +
 lib/crc/Kconfig                 |  7 +++++++
 rust/bindings/bindings_helper.h |  1 +
 rust/kernel/crc_ccitt.rs        | 26 ++++++++++++++++++++++++++
 rust/kernel/lib.rs              |  2 ++
 5 files changed, 37 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 857ad039c997..f6d0a4fecc41 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -7210,6 +7210,7 @@ T:	git https://git.kernel.org/pub/scm/linux/kernel/git/ebiggers/linux.git crc-ne
 F:	Documentation/staging/crc*
 F:	include/linux/crc*
 F:	lib/crc/
+F:	rust/kernel/crc*
 F:	scripts/gen-crc-consts.py
 
 CREATIVE SB0540
diff --git a/lib/crc/Kconfig b/lib/crc/Kconfig
index 927fc6a6b2b9..628da2d30fc8 100644
--- a/lib/crc/Kconfig
+++ b/lib/crc/Kconfig
@@ -32,6 +32,13 @@ config CRC_CCITT
 	  The CRC-CCITT library functions.  Select this if your module uses any
 	  of the functions from <linux/crc-ccitt.h>.
 
+config RUST_CRC_CCITT_ABSTRACTIONS
+	bool
+	depends on RUST
+	select CRC_CCITT
+	help
+	  This enables the Rust abstraction for the CRC-CCITT API.
+
 config CRC_ITU_T
 	tristate
 	help
diff --git a/rust/bindings/bindings_helper.h b/rust/bindings/bindings_helper.h
index cc41dc946757..f2206f6e1833 100644
--- a/rust/bindings/bindings_helper.h
+++ b/rust/bindings/bindings_helper.h
@@ -49,6 +49,7 @@
 #include <linux/cpu.h>
 #include <linux/cpufreq.h>
 #include <linux/cpumask.h>
+#include <linux/crc-ccitt.h>
 #include <linux/cred.h>
 #include <linux/debugfs.h>
 #include <linux/device/faux.h>
diff --git a/rust/kernel/crc_ccitt.rs b/rust/kernel/crc_ccitt.rs
new file mode 100644
index 000000000000..6042ada16967
--- /dev/null
+++ b/rust/kernel/crc_ccitt.rs
@@ -0,0 +1,26 @@
+// SPDX-License-Identifier: GPL-2.0
+
+//! CRC-CCITT computation.
+//!
+//! C header: [`include/linux/crc-ccitt.h`](srctree/include/linux/crc-ccitt.h)
+
+/// Computes the CRC-CCITT of `data`, starting from the seed value `crc`.
+///
+/// Pass the result back in as `crc` to compute the checksum of a buffer
+/// incrementally.
+///
+/// # Examples
+///
+/// ```
+/// use kernel::crc_ccitt::crc_ccitt;
+///
+/// let one_shot = crc_ccitt(0xffff, b"hello world");
+/// let split = crc_ccitt(crc_ccitt(0xffff, b"hello "), b"world");
+/// assert_eq!(one_shot, split);
+/// ```
+#[inline]
+pub fn crc_ccitt(crc: u16, data: &[u8]) -> u16 {
+    // SAFETY: `data.as_ptr()` is valid for reads of `data.len()` bytes for the
+    // duration of the call, since it is derived from a live shared slice.
+    unsafe { bindings::crc_ccitt(crc, data.as_ptr(), data.len()) }
+}
diff --git a/rust/kernel/lib.rs b/rust/kernel/lib.rs
index db238655c700..5aa46a1982df 100644
--- a/rust/kernel/lib.rs
+++ b/rust/kernel/lib.rs
@@ -64,6 +64,8 @@
 #[cfg(CONFIG_CPU_FREQ)]
 pub mod cpufreq;
 pub mod cpumask;
+#[cfg(CONFIG_RUST_CRC_CCITT_ABSTRACTIONS)]
+pub mod crc_ccitt;
 pub mod cred;
 pub mod debugfs;
 pub mod device;

-- 
2.56.1

